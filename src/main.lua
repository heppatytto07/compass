display.setStatusBar( display.HiddenStatusBar )
math.randomseed(os.time())

--Muuttujat
local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3) --random oikea kultisti

local currentImage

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
			{character = "Player", image = "pelaaja.png", text = "Where exactly will my workspace be?"},
			{character = "Sarah", image = "hahmo.png", text = "Where's your workspace? I doubt you'll be needing that hahah!"},
			{character = "Sarah", image = "hahmo.png", text = "Oh don't look so concerned, everything's going to go just fine!"}
		},

		frames = {
			{image = "pimeys.png", changeTime = 5000}, 
			{image = "kukanesittely.png", changeTime = 5000},
			{image = "kukka.png", changeTime = 5000}
		},

		dialogue2 = { --Voi lisata dialogina selityksen kukasta alkuun
			{character = "Player", image = "pelaaja.png", text = "Wha-at? Woah that is so beautiful"},
			{character = "Sarah", image = "hahmo.png", text = "This flower will awaken your sleeping skills. Will you eat it?"},
		},

		choices = {"Yes", "No"}
	}

	act3 = {
		dialogue = {
			{character = "Sarah", image = "hahmo.png", text = "Which cultist is the most important?"}
		},

		cultists = {"cultist1", "cultist2", "cultist3"}
	}

	goodEnding = {
		frames = {
			{image = "juhlinta.png", changeTime = 5000}, 
			{image = "valaistuminen.png", changeTime = 5000},
			{image = "loppu.png", changeTime = 5000}
		},
	}

	badEnding = {
		frames = {
			{image = "suru.png", changeTime = 5000}, 
			{image = "uhraus.png", changeTime = 5000},
			{image = "peittyy.png", changeTime = 5000},
			{image = "kasvivaltaa.png", changeTime = 5000},
			{image = "huonoloppu.png", changeTime = 5000}
		},
	}
}

--Funktiot

local function clearScreen()
--varmistaa ettei naytolla ole mitaan
end

local function transitionTo() --Handlaa transitiot (black screen)
	
	local fade = display.newRect( --Koko nayton peittava suorakulmio
		display.contentCenterX,
		display.contentCenterY,
		display.contentWidth,
		display.contentHeight
	)

	fade:setFillColor(0, 0, 0) --Asettaa varin mustaksi
	fade.alpha = 0 --Ensin nakymaton

	--Tahan transition.to logiikka, jossa fade.alpha muutetaan 1 ja sitten taas 0 jonkun ajan kuluessa

end 

local function showImage() --Nayttaa kuvan

	currentImage = display.newImageRect(

	)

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

local function showContract() 
--nayttaa sopimuksen
end

local function drawSignature()
--Allekirjoita sopimus
end

--Funktiokutsut
