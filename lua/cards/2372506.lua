-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2372506, "Chaos Magical Hats", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When your opponent activates a monster effect, or a Normal Spell/Trap Card: Choose 3 Spells/Traps with different names from your Deck and 1 monster in your Main Monster Zone that mentions \"Light and Darkness Ritual\". Special Summon the Spells/Traps as Normal Monsters (Spellcaster/DARK/Level 8/ATK 0/",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "chaos magical hats" }, race = "Spellcaster", attribute = "DARK", kind = "spelltrap", level = 8, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
