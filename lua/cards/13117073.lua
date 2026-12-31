-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13117073, "Barricadeborg Blocker", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 monsters with different names\nIf this card is Link Summoned: You can discard 1 card; during the End Phase of this turn, add 1 Continuous or Field Spell from your GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell", isContinuous = true, isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
