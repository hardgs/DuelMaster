-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35800511, "Superheavy Samurai Soulbuster Gauntlet", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "During either player's Damage Step, when a Defense Position \"Superheavy Samurai\" monster you control battles an opponent's monster, and you have no Spell/Trap Cards in your Graveyard: You can send this card from your hand to the Graveyard; your battling monster's DEF becomes double its original DEF ",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "end_turn" })
    end,
  }
end)
