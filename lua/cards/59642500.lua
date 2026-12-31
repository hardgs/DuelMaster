-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59642500, "Masked HERO Anki", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly, but when it does so using this effect, the battle damage inflicted to your opponent is halved.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys an opponent's monster by battle and sends it to the GY: You can add 1 \"Change\" Quick-Play Spell Card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "change" }, kind = "spell", isQuickPlay = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
