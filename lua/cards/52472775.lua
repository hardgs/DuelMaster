-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52472775, "Prayers of the Voiceless Voice", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card can be used to Ritual Summon any LIGHT Ritual Monster. You must also Tribute LIGHT monsters from your hand or field whose total Levels equal or exceed the Level of the Ritual Monster. If a face-up LIGHT Ritual Monster(s) you control leaves the field by an opponent's card effect (except dur",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "LIGHT", kind = "monster", isRitual = true } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "sauravis, the ancient and ascended", "saffira, queen of dragons", "skull guardian, protector of the voiceless voice" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
