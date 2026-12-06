extends State
class_name FollowPlayer

@export var followerComponent: FollowerComponent

func enter():
	followerComponent.target = GameManager.player

func exit():
	followerComponent.target = null
