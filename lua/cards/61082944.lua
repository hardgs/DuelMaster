-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61082944, "Spiritual Power Recovery Potion", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is always treated as a \"Possessed\" card.)\nBanish any number of Spellcaster monsters and/or Spells from your GY; monsters you control gain 200 ATK x the number banished, and if they do, you gain 400 LP x the number banished.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and t:isMonster() end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can banish this card from your GY; Special Summon any number of Spellcaster monsters with different Attributes from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
