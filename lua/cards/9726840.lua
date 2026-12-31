-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9726840, "Sky Striker Mobilize - Linkage!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control no monsters in your Main Monster Zone: You cannot Special Summon monsters from the Extra Deck for the rest of this turn after this card resolves, except \"Sky Striker Ace\" monsters, also send 1 other card you control to the GY, and if you do, Special Summon 1 \"Sky Striker Ace\" monster ",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "sky striker ace" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
