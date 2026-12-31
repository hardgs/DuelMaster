-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30698243, "Red Hypernova Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can banish this card, also banish as many cards in your opponent's field and GY as possible, then you can Special Summon 1 \"Red Nova Dragon\" from your Extra Deck (this is treated as a Synchro Summon).",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "red nova dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
