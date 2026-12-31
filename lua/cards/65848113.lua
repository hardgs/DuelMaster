-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65848113, "DoomZ XIII Over - Graflareio", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; add 1 \"DoomZ\" Spell/Trap from your Deck to your hand, then you can destroy 1 card on the field.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "doomz" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by card effect: You can Special Summon 1 non-Xyz \"DoomZ\" monster from your Deck or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "doomz" }, kind = "monster", notXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
