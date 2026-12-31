-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93892436, "Performapal Swincobra", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster you control inflicts battle damage to your opponent: You can send the top card of your opponent's Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
