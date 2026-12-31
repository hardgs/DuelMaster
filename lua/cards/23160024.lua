-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23160024, "Amorphous Persona", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Amorphage\" monsters on the field gain 300 ATK and DEF. Up to twice per turn, if an \"Amorphage\" monster(s) you control is Tributed, draw 1 card.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "amorphage" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your Graveyard; Tribute Pendulum Monsters from your hand or field whose total Levels exactly equal 8, then Ritual Summon 1 \"Amorphactor Pain, the Imagination Dracoverlord\" from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
