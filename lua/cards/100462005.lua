-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100462005, "Wisprath Magistus", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 \"Magistus\" or Spellcaster monster you control and 1 face-up monster your opponent controls; equip that opponent's face-up monster to your monster as an Equip Spell that gives it 500 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "magistus" }, race = "Spellcaster", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase, if this card is in your GY: You can target 1 Fusion, Synchro, Xyz, or Link Monster in your GY; shuffle both it and this card into the Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isFusion = true, isSynchro = true, isXyz = true, isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
