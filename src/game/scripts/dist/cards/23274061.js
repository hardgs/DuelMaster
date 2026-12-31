// GENERATED from 23274061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23274061, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack twice during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "If this card battles, negate the effects of the monster it battled, after damage calculation (including in the Graveyard).",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Wattsquirrel" });
