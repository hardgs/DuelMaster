-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38001022, "Barian's Seal", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When your opponent activates a Spell/Trap Card, or monster effect, while you control a \"CXyz\" monster, or a monster with \"Number C101\" through \"Number C107\" in its name: Negate that activation, then you can attach 1 monster from the field or either GY to 1 Xyz Monster you control.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "cxyz" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; Special Summon 2 \"Umbral Horror\" monsters from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "umbral horror" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
