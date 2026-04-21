extends Node

signal player_died
signal player_respawned

signal item_picked_up(item: Resource, by: Node)
signal cover_entered(player: Node, cover: Node)
signal cover_exited(player: Node)

signal dialogue_started(speaker: Node)
signal dialogue_ended

signal quest_started(quest_id: StringName)
signal quest_completed(quest_id: StringName)

signal scene_transition_started(target: String)
signal scene_transition_ended
