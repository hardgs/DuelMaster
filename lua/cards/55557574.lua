-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55557574, "Thunderspeed Summon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 10 non-DARK monster with ? ATK from your Deck to your hand, then, immediately after this effect resolves", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", level = 10, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
