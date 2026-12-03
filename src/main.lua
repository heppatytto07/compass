display.setStatusBar( display.HiddenStatusBar )
math.randomseed(os.time())

--Muuttujat
local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3) --random oikea kultisti

local currentImage
local frameTimer

--Taulukko kaikille tarinan kohtauksille
local acts = {
	intro = {
		frames = {
			{image = "kaytava.png", changeTime = 5000}, --Framet, ensin kuva ja sitten vaihtoaika (nyt 5s)
			{image = "kirjeputoaa.png", changeTime = 5000} --Vaihdetaan nimet kun oikeat file nimet tiedossa
		}
	},

	act1 = {
		frames = {
			{image = "tyopaikka.png", changeTime = 5000},
			{image = "npctervehtii.png", changeTime = 5000}
		},

		dialogue = {
			{character = "???", image = "hahmo.png", text = "I see you've made it here!"}, --Vaihdetaan hahmon nimet ja kuvat oikeiksi
			{character = "???", image = "hahmo.png", text = "Oh sorry, where are my manners!"},
			{character = "Sarah", image = "hahmo.png", text = "I'm Sarah! Come on in!"}
		}
	},

	act2 = {
		dialogue = {
			{character = "Player", text = "Where exactly will my workspace be?"},
			{character = "Sarah", image = "hahmo.png", text = "Where's your workspace? I doubt you'll be needing that hahah!"},
			{character = "Sarah", image = "hahmo.png", text = "Oh don't look so concerned, everything's going to go just fine!"}
		},

		frames = {
			{image = "pimeys.png", changeTime = 5000}, 
			{image = "kukanesittely.png", changeTime = 5000},
			{image = "kukka.png", changeTime = 5000}
		},

		dialogue2 = { --Voi lisata dialogina selityksen kukasta alkuun
			{character = "Player", text = "Wha-at? Woah that is so beautiful"},
			{character = "Sarah", image = "hahmo.png", text = "This flower will awaken your sleeping skills. Will you eat it?"},
		},

		choices = {"Yes", "No"}
	},

	act3 = {
		dialogue = {
			{character = "Sarah", image = "hahmo.png", text = "Which cultist is the most important?"}
		},

		cultists = {
			normal = "cultist.png",
			highlighted = "cultistHighlighted.png"
		}
	},

	goodEnding = {
		frames = {
			{image = "juhlinta.png", changeTime = 5000}, 
			{image = "valaistuminen.png", changeTime = 5000},
			{image = "loppu.png", changeTime = 5000}
		}
	},

	badEnding = {
		frames = {
			{image = "suru.png", changeTime = 5000}, 
			{image = "uhraus.png", changeTime = 5000},
			{image = "peittyy.png", changeTime = 5000},
			{image = "kasvivaltaa.png", changeTime = 5000},
			{image = "pahaloppu1.png", changeTime = 5000}
		}
	}
}

--Funktiot

local function clearScreen() --varmistaa ettei naytolla ole mitaan

	if frameTimer then --Varmistaa etta timer poistetaan ennen uuden luomista
		timer.cancel(frameTimer)
		frameTimer = nil
	end
	
		if currentImage then
		currentImage:removeSelf()
		currentImage = nil
	end

end

local function transitionTo(nextAct) --Handlaa transitiot (black screen)
	
	local fade = display.newRect( --Koko nayton peittava suorakulmio
		display.contentCenterX,
		display.contentCenterY,
		display.actualContentWidth,
		display.actualContentHeight
	)

	fade:setFillColor(0, 0, 0) --Asettaa varin mustaksi
	fade.alpha = 0 --Ensin nakymaton

	transition.to(fade, {
		time = 700, --Nakyvaksi 700ms aikana
		alpha = 1,
		onComplete = function()
			clearScreen() --Tyhjenna naytto
			nextAct() --Seuraava scene
			fade:toFront() --Tuodaan nakyma paallimmaiseksi

			transition.to(fade, {
				time = 700, --Nakymattomaksi 700ms aikana
				alpha = 0,
				onComplete = function()
					fade:removeSelf()
				end
			})
		end
	})
end 

local function showImage(imageName) --Nayttaa kuvan

	if currentImage then --Poistaa jo olemassa olevan kuvan
		currentImage:removeSelf()
		currentImage = nil
	end
	
	currentImage = display.newImageRect(
		imageName,
		display.actualContentWidth,
		display.actualContenHeight
	)

	currentImage.x = display.contentCenterX
	currentImage.y = display.contentCenterY

end

local function playFrames() 
--Toistaa animaatio sequencen kayttamalla showImage funktiota
end

local function showDialogue()
--Nayttaa dialogin
end

local function showChoices()
--Nayttaa valinnat/vaihtoehdot
end

local function showContract() --nayttaa sopimuksen

	showImage("sopimus.png")

end
