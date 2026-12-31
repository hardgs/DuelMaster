-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465008, "Infernity Spear Bearer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned: You can Special Summon 1 \"Infernity\" monster with 0 ATK from your Deck, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernity" }, kind = "monster", atk = 0 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card and 1 other \"Infernity\" card from your GY; send 1 \"Void\" Spell/Trap from your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "void" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
