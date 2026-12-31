-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51447164, "T.G. Blade Blaster", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when your opponent activates a Spell/Trap Card that targets this face-up card: You can send 1 card from your hand to the Graveyard; negate the effect.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's turn: You can banish 1 \"T.G.\" monster from your Graveyard; banish this face-up card on the field (this is a Quick Effect).",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    description = "During the next Standby Phase after this card was banished by this effect: Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
