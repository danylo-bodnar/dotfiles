local M = {}

-- `patterns` are Lua patterns tried in priority order, each searched upward
-- from the current file. Falls back to the cwd.
local function find_root(patterns)
	local name = vim.api.nvim_buf_get_name(0)
	local start = name ~= "" and vim.fs.dirname(name) or vim.uv.cwd()
	for _, pattern in ipairs(patterns) do
		local found = vim.fs.find(function(entry)
			return entry:match(pattern) ~= nil
		end, { upward = true, path = start })
		if found[1] then
			return vim.fs.dirname(found[1])
		end
	end
	return vim.uv.cwd()
end

local function run_build(opts)
	if vim.fn.executable(opts.cmd[1]) == 0 then
		vim.notify(opts.cmd[1] .. " executable not found in PATH", vim.log.levels.ERROR)
		return
	end

	vim.notify("Running " .. opts.name .. "...", vim.log.levels.INFO)

	vim.system(opts.cmd, { text = true, cwd = opts.cwd }, function(obj)
		local output = (obj.stdout or "") .. "\n" .. (obj.stderr or "")
		local entries = opts.parser(output)

		vim.schedule(function()
			if obj.code == 0 then
				vim.notify(opts.name .. " succeeded", vim.log.levels.INFO)
				vim.fn.setqflist({})
				vim.cmd("cclose")
			else
				vim.fn.setqflist({}, " ", { title = opts.name, items = entries })
				if #entries > 0 then
					vim.cmd("copen")
					vim.notify(opts.name .. " failed", vim.log.levels.ERROR)
				else
					vim.notify(opts.name .. " failed (no parseable errors found, check output manually)", vim.log.levels.WARN)
				end
			end
		end)
	end)
end

--------------------------------------------------------------------------
-- dotnet
--------------------------------------------------------------------------

local function parse_msbuild(output)
	local entries, seen = {}, {}
	for line in output:gmatch("([^\n]+)") do
		local file, lnum, col, msg = line:match("^(.+)%((%d+),(%d+)%): (.+)$")
		if file then
			local key = file .. ":" .. lnum .. ":" .. col .. ":" .. msg
			if not seen[key] then
				seen[key] = true
				local typ = msg:match("^[eE]rror") and "E" or msg:match("^[wW]arning") and "W" or nil
				table.insert(entries, {
					filename = file,
					lnum = tonumber(lnum),
					col = tonumber(col),
					text = msg,
					type = typ,
				})
			end
		end
	end
	return entries
end

function M.dotnet_build()
	local root = find_root({ "%.slnx?$", "%.csproj$" })
	run_build({
		name = "dotnet build",
		cmd = { "dotnet", "build", "/nologo", "/v:q", "/property:GenerateFullPaths=true" },
		cwd = root,
		parser = parse_msbuild,
	})
end

--------------------------------------------------------------------------
-- JS / React (tsc + eslint)
--------------------------------------------------------------------------

local function parse_js(output)
	local entries, seen = {}, {}
	local current_file = nil

	local function add(file, lnum, col, sev, msg)
		local key = file .. ":" .. lnum .. ":" .. col .. ":" .. msg
		if not seen[key] then
			seen[key] = true
			local typ = sev and sev:lower():match("^err") and "E"
				or sev and sev:lower():match("^warn") and "W"
				or nil
			table.insert(entries, {
				filename = file,
				lnum = tonumber(lnum),
				col = tonumber(col),
				text = msg,
				type = typ,
			})
		end
	end

	for line in output:gmatch("([^\r\n]+)") do
		local file, lnum, col, sev, msg = line:match("^(.-)%((%d+),(%d+)%): (%a+) (.+)$")
		if file then
			add(file, lnum, col, sev, msg)
		else
			local hdr = line:match("^%.?/?([%w%-%._/]+%.[jt]sx?)%s*$")
			if hdr then
				current_file = hdr
			else
				local lnum2, col2, sev2, msg2 = line:match("^%s*(%d+):(%d+)%s+(%a+)%s+(.+)$")
				if lnum2 and current_file then
					add(current_file, lnum2, col2, sev2, msg2)
				end
			end
		end
	end
	return entries
end

function M.react_build(variant)
	variant = variant or "typecheck"
	local root = find_root({ "^package%.json$" })

	local cmd
	if variant == "typecheck" then
		cmd = { "npx", "tsc", "--noEmit", "--pretty", "false" }
	elseif variant == "lint" then
		cmd = { "npx", "eslint", ".", "--format", "compact" }
	else
		if vim.fn.filereadable(root .. "/pnpm-lock.yaml") == 1 then
			cmd = { "pnpm", "run", "build" }
		elseif vim.fn.filereadable(root .. "/yarn.lock") == 1 then
			cmd = { "yarn", "build" }
		else
			cmd = { "npm", "run", "build" }
		end
	end

	run_build({
		name = "react " .. variant,
		cmd = cmd,
		cwd = root,
		parser = parse_js,
	})
end

--------------------------------------------------------------------------
-- Commands
--------------------------------------------------------------------------

vim.api.nvim_create_user_command("DotnetBuild", M.dotnet_build, { desc = "Run dotnet build, results in quickfix" })

vim.api.nvim_create_user_command("ReactBuild", function(cmd_opts)
	M.react_build(cmd_opts.args ~= "" and cmd_opts.args or nil)
end, {
	desc = "Run React/TS build (typecheck|lint|build), results in quickfix",
	nargs = "?",
	complete = function()
		return { "typecheck", "lint", "build" }
	end,
})

return M
