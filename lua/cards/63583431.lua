-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63583431, "Gogogo Talisman", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you control 2 or more \"Gogogo\" monsters, you take no effect damage. Once per turn, when an attack is declared involving a \"Gogogo\" monster you control: You can activate this effect; that monster you control cannot be destroyed by that battle.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
