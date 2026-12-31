-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50608164, "Masked HERO Koga", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each monster your opponent controls.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
  c:quick{
    range = { "grave", "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"HERO\" monster from your Graveyard, then target 1 face-up monster on the field; that target loses ATK equal to the ATK of the monster banished to activate this effect, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "hero" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
