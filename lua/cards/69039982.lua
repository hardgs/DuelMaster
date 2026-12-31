-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69039982, "Crusadia Revival", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Crusadia\" Link Monsters on the field gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "crusadia" }, kind = "monster", isLink = true }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Crusadia\" Link Monster you control; this turn (even if this card leaves the field), it can attack all monsters your opponent controls once each, also other monsters you control cannot attack.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "crusadia" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
