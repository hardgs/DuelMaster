// GENERATED from 7864030.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(7864030, (c) => {
  c.trigger({
    range: ["hand", "grave"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack while you have no Spell/Trap Cards in your Graveyard: You can send this card from your hand to the Graveyard, then target 1 \"Superheavy Samurai\" monster you control; change the attack target to it and perform damage calculation.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["superheavy samurai"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an opponent's monster declares an attack: You can change the attack target to this card and perform damage calculation.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Superheavy Samurai Blowtorch" });
