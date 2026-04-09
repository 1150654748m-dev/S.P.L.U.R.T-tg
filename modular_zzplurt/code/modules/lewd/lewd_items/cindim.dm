/obj/item/condom
	name = "condom"
	desc = "A standard condom."
	icon = 'modular_zzplurt/icons/obj/lewd/condom.dmi'
	icon_state = "condom"
	item_state = "condom"
	w_class = WEIGHT_CLASS_TINY
	var/used = FALSE
	var/filled = FALSE
/obj/item/condom/examine(mob/user)
	. = ..()
	if(filled)
		. += span_notice("It appears to be filled.")
// 超大号/超弹性避孕套
/obj/item/condom/large
	name = "extra large condom"
	desc = "An extra stretchy, extra large condom that can hold multiple loads and grow to different sizes. Perfect for making a collection!"
	icon_state = "condom_large_0"
	item_state = "condom_large"
	
	var/max_loads = 5
	var/current_loads = 0
	var/growth_stage = 0
	var/list/growth_icons = list(
		"condom_large_0",
		"condom_large_1", 
		"condom_large_2",
		"condom_large_3",
		"condom_large_4",
		"condom_large_5"
	)
/obj/item/condom/large/examine(mob/user)
	. = ..()
	if(current_loads > 0)
		. += span_notice("It has [current_loads]/[max_loads] loads and is at growth stage [growth_stage].")
	else
		. += span_notice("It's empty and ready to be filled. It can hold up to [max_loads] loads.")
/obj/item/condom/large/proc/add_load()
	if(current_loads < max_loads)
		current_loads++
		growth_stage = min(current_loads, 5)
		update_icon()
		name = "extra large condom ([current_loads]/[max_loads])"
		return TRUE
	return FALSE
/obj/item/condom/large/update_icon()
	if(growth_stage < length(growth_icons))
		icon_state = growth_icons[growth_stage + 1]
	else
		icon_state = growth_icons[length(growth_icons)]
/obj/item/condom/large/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/reagent_containers))
		if(add_load())
			to_chat(user, span_notice("You add a load to [src]. It now has [current_loads]/[max_loads] loads."))
		else
			to_chat(user, span_warning("[src] is already full!"))
		return TRUE
	return ..()
/obj/item/condom/large/attack_self(mob/user)
	. = ..()
	var/list/options = list()
	if(current_loads > 0)
		options["Empty"] = "empty"
	options["Inspect"] = "inspect"
	
	var/choice = tgui_input_list(user, "What do you want to do with [src]?", "Condom Options", options)
	
	switch(choice)
		if("empty")
			empty_condom(user)
		if("inspect")
			to_chat(user, span_notice("[src] has [current_loads]/[max_loads] loads and is at growth stage [growth_stage]/5."))
/obj/item/condom/large/proc/empty_condom(mob/user)
	if(current_loads > 0)
		current_loads = 0
		growth_stage = 0
		update_icon()
		name = initial(name)
		to_chat(user, span_notice("You empty [src]."))
	else
		to_chat(user, span_warning("[src] is already empty!"))
