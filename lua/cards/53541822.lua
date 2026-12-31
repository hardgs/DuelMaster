-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53541822, "Ancient Gear Duel", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "\"Ancient Gear Golem\", and monsters that mention it, in your Monster Zone are unaffected by your opponent's activated monster effects. If your opponent controls a monster: You can Fusion Summon 1 Fusion Monster that mentions \"Ancient Gear Golem\" from your Extra Deck, by banishing monsters from your f",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "ancient gear golem" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "grave", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
