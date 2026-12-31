-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20590515, "Conquistador of the Golden Land", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Special Summon this card as a Normal Monster (Zombie/LIGHT/Level 5/ATK 500/DEF 1800) (this card is also still a Trap), then, if you control \"Eldlich the Golden Lord\", you can destroy 1 face-up card on the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During the End Phase: You can banish this card from your GY; Set 1 \"Eldlixir\" Spell/Trap directly from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "eldlixir" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
