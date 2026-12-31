-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57282724, "World Gears of Theurlogical Demiurgy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be used as Link Material. This Link Summoned card is unaffected by other monsters' effects. You can only use each of the following effects of \"World Gears of Theurlogical Demiurgy\" once per turn.\n\u{25cf} During your Main Phase, if you control this card that was Link Summoned using 3 monsters that h",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "world legacy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
