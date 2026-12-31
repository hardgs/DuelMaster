-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66970385, "Last Chapter of the Noble Knights", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a monster and you control no monsters: You can target 1 \"Noble Arms\" Equip Spell Card and 1 appropriate \"Noble Knight\" monster in your Graveyard; Special Summon that monster, and if you do, equip that Equip Spell Card to that appropriate monster.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "noble arms", "noble knight" }, kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
