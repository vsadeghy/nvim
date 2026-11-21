--- stylua: ignore
---@diagnostic disable: undefined-global
local ls = require "luasnip"
for _, ft in ipairs {"typescriptreact","javascript", "javascriptreact"} do
	ls.filetype_extend(ft, {"typescript"})
end

local function first(_, x) return x.captures[1] end

return {
	s({ name = "LOG", trig = "([^%s]+)%;L", snippetType = "autosnippet", regTrig = true },
		fmta([[console.log({ "<>": <> });]], { f(first), f(first) })
	),
	s({ name = "log", trig = "([^%s]+)%;l", snippetType = "autosnippet", regTrig = true },
		fmta([[console.log({ "<>": <> });]], { f(first), f(first) })
	),
	s({ name = "debug", trig = "([^%s]+)%;d", snippetType = "autosnippet", regTrig = true },
		fmta([[console.debug({ "<>": <> });]], { f(first), f(first) })
	),
	s({ name = "dir", trig = "([^%s]+)%;D", snippetType = "autosnippet", regTrig = true },
		fmta([[console.dir({ "<>": <> }, {depth: null, customInspect: true});]], { f(first), f(first) })
	),
	s({ name = "destruct", trig = "([^%s]+)%;x", snippetType = "autosnippet", regTrig = true },
		fmta([[const { <> } = <>;<>]], { i(1), f(first), i(2) })
	),
	s({ name = "log", trig = ";l", snippetType = "autosnippet"}, fmta([[console.log(<>);<>]], {
		i(1), i(2)
	})),
	s({ name = "import", trig = ";i", snippetType = "autosnippet"}, fmta([[import {<>} from "<>";<>]], {
		i(2), i(1), i(3)
	})),
	s({ name = "destruct", trig = ";x", snippetType = "autosnippet"}, fmta([[const {<>} = <>;<>]], {
		i(2), i(1), i(3)
	}))
}
