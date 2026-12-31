-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34298391, "Mind Scan", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While you have a \"Toon\" card in your field or GY, your opponent must keep their hand revealed, also you can look at their Set cards at any time. If you have a Toon monster and a \"Toon\" Spell in your field and/or GY: You can declare 1 card name (you cannot declare a name whose effect has been activat",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
