-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85065943, "Saint Azamina", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card was Fusion Summoned this turn (Quick Effect): You can Special Summon 1 Level 9 or lower \"Azamina\" monster from your Deck or Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "azamina" }, kind = "monster", levelMax = 9 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
