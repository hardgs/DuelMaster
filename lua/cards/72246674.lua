-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72246674, "Gladiator Beast Dareios", function(c)
  c:continuous{
    range = { "monster" },
    description = "During your opponent's Battle Phase, \"Gladiator Beast\" monsters you control cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "gladiator beast" }, race = "Beast", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can Special Summon 1 Level 4 or lower \"Gladiator Beast\" monster from your hand or GY, or if your opponent controls a monster, you can Special Summon 1 \"Gladiator Beast\" monster from your Deck instead, also for the rest of this turn, you can only use \"Gladiator Beas",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
