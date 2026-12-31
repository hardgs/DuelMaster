-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48381268, "Morphtronic Boarden", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: \"Morphtronic\" monsters you control can attack your opponent directly.\n\u{25cf} While in Defense Position: Other \"Morphtronic\" monsters you control cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "morphtronic" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
