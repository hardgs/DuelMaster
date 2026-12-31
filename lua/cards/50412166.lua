-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50412166, "Charm of Shabti", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card; until the End Phase, \"Gravekeeper's\" monsters you control cannot be destroyed by battle.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "gravekeeper's" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
