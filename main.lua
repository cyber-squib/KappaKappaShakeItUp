function love.load()

  _scene=setmetatable({},SceneTitle):init()
  
  _bVGamepad={}
  
  _bVGamepad[1]=false

  _bVGamepad[2]=false

  _bVGamepad[3]=false

  _bVGamepad[4]=false

  _bVGamepad[5]=false

  _bVGamepad[6]=false

  _bVGamepad[7]=false

  _bVGamepad[8]=false
  
  _gVGamepad={}

  _gVGamepad[01]=love.graphics.newImage("resource/202611020658_VirtualGamepad.png")

  _gVGamepad[02]=love.graphics.newImage("resource/202611020658_VirtualGamepad_DpadLeft.png")

  _gVGamepad[03]=love.graphics.newImage("resource/202611020658_VirtualGamepad_DpadRight.png")

  _gVGamepad[04]=love.graphics.newImage("resource/202611020658_VirtualGamepad_DpadUp.png")

  _gVGamepad[05]=love.graphics.newImage("resource/202611020658_VirtualGamepad_DpadDown.png")

  _gVGamepad[06]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face1.png")

  _gVGamepad[07]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face2.png")

  _gVGamepad[08]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face3.png")

  _gVGamepad[09]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face4.png")

  _gVGamepad[10]=love.graphics.newImage("resource/202611020658_VirtualGamepadXbox.png")

  _gVGamepad[11]=_gVGamepad[02]

  _gVGamepad[12]=_gVGamepad[03]

  _gVGamepad[13]=_gVGamepad[04]

  _gVGamepad[14]=_gVGamepad[05]

  _gVGamepad[15]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face1_Xbox.png")

  _gVGamepad[16]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face2_Xbox.png")

  _gVGamepad[17]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face3_Xbox.png")

  _gVGamepad[18]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face4_Xbox.png")

  _gVGamepad[19]=love.graphics.newImage("resource/202611020658_VirtualGamepadPlaystation.png")

  _gVGamepad[20]=_gVGamepad[02]

  _gVGamepad[21]=_gVGamepad[03]

  _gVGamepad[22]=_gVGamepad[04]

  _gVGamepad[23]=_gVGamepad[05]

  _gVGamepad[24]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face1_Playstation.png")

  _gVGamepad[25]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face2_Playstation.png")

  _gVGamepad[26]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face3_Playstation.png")

  _gVGamepad[27]=love.graphics.newImage("resource/202611020658_VirtualGamepad_Face4_Playstation.png")

end

--_ios=false

function love.draw()

  local c=_vGamepadTypeColor[_gamepadCurrentType]

  love.graphics.clear(0xf9/0xff,0x92/0xff,0x52/0xff,0xff/0xff)
  
  love.graphics.clear(c[1],c[2],c[3],1)

  local scale
  
  if not _ios then
  
    scale=1
    
  else
  
    scale=59/128
    
    scale=scale*(love.graphics.getWidth()/955)
  
  end
  
  local xo,yo
  
  if not _ios then
  
    xo,yo=0,0
    
  else
  
    xo,yo=77,-63
    
    --yo=yo+love.graphics.getHeight()/2
  
  end
  
  love.graphics.translate(0,(117-477)*scale+love.graphics.getHeight()/2)
  
  --assert(false,":"..220/scale)
  
  love.graphics.scale(scale)

  love.graphics.translate(480+xo,0)--180+yo-love.graphics.getHeight()/2/scale)

  if _draw then _draw() end
  
  local x,y=-480,-180
  
  love.graphics.draw(_gVGamepad[1+_offsetVGamepad*9],x,y)
  
  for i=1,8 do
  
    if not _bVGamepad[i] then
  
      love.graphics.draw(_gVGamepad[i+1+_offsetVGamepad*9],x,y)
    
    end
  
  end

end

function love.mousepressed(x,y,b,t)

  if not _ios  then

    if b==1 then
    
      _bVGamepad[5]=true
    
    elseif b==2 then
    
      _bVGamepad[6]=true
    
    elseif b==4 then
    
      _bVGamepad[7]=true
    
    elseif b==5 then
    
      _bVGamepad[8]=true
    
    end
    
    _mousepressed(x,y,b,t)
  
  end

end

function love.mousereleased(x,y,b,t)

  if not _ios  then

    if b==1 then
    
      _bVGamepad[5]=false
    
    elseif b==2 then
    
      _bVGamepad[6]=false
    
    elseif b==4 then
    
      _bVGamepad[7]=false
    
    elseif b==5 then
    
      _bVGamepad[8]=false
    
    end
  
  end

end

function love.keypressed(k,s,r)

  if k=='left' then
  
    _bVGamepad[1]=true
  
  elseif k=='right' then
  
    _bVGamepad[2]=true
  
  elseif k=='up' then
  
    _bVGamepad[3]=true
  
  elseif k=='down' then
  
    _bVGamepad[4]=true
  
  end

  _keypressed(k,s,r)

end

function love.keyreleased(k,s,r)

  if k=='left' then
  
    _bVGamepad[1]=false
  
  elseif k=='right' then
  
    _bVGamepad[2]=false
  
  elseif k=='up' then
  
    _bVGamepad[3]=false
  
  elseif k=='down' then
  
    _bVGamepad[4]=false
  
  end

end

function love.gamepadpressed(j,b)

  if b=='dpleft' then
  
    _bVGamepad[1]=true
  
  elseif b=='dpright' then
  
    _bVGamepad[2]=true
  
  elseif b=='dpup' then
  
    _bVGamepad[3]=true
  
  elseif b=='dpdown' then
  
    _bVGamepad[4]=true

  elseif b==_faceButton.right then
  
    _bVGamepad[5]=true
  
  elseif b==_faceButton.bottom then
  
    _bVGamepad[6]=true
  
  elseif b==_faceButton.top then
  
    _bVGamepad[7]=true
  
  elseif b==_faceButton.left then
  
    _bVGamepad[8]=true
  
  end

  _gamepadpressed(j,b)

end

function love.gamepadreleased(j,b)

  if b=='dpleft' then
  
    _bVGamepad[1]=false
  
  elseif b=='dpright' then
  
    _bVGamepad[2]=false
  
  elseif b=='dpup' then
  
    _bVGamepad[3]=false
  
  elseif b=='dpdown' then
  
    _bVGamepad[4]=false

  elseif b==_faceButton.right then
  
    _bVGamepad[5]=false
  
  elseif b==_faceButton.bottom then
  
    _bVGamepad[6]=false
  
  elseif b==_faceButton.top then
  
    _bVGamepad[7]=false
  
  elseif b==_faceButton.left then
  
    _bVGamepad[8]=false
  
  end

end

_gamepadType={

  playstation=1;
  
  xbox=2;
  
  nintendo=3;

}

_vGamepadTypeColor={

  {0x11/0xff,0xad/0xff,0xc1/0xff}; -- playstation

  {0x5b/0xff,0xb3/0xff,0x61/0xff}; -- xbox

  {0xf9/0xff,0x92/0xff,0x52/0xff}; -- nintendo

}

_gamepadCurrentType=_gamepadType.playstation

_faceButtonRegular={

  bottom="a";
  
  right="b";
  
  left="x";
  
  top="y";

}

_faceButtonNintendo={

  bottom="b";
  
  right="a";
  
  left="y";
  
  top="x";

}

_faceButton=_faceButtonRegular

if _gamepadCurrentType==_gamepadType.nintendo then

  _faceButton=_faceButtonNintendo
  
end

_offsetVGamepad=0

if _gamepadCurrentType==_gamepadType.xbox then

  _offsetVGamepad=1
  
elseif _gamepadCurrentType==_gamepadType.playstation then

  _offsetVGamepad=2

end

function _touchpadButton(x,y,w,h)

  local b
  
  local c=h/2
  
  local a=.14
  
  local m=0

  if x<w/4 then
  
    b=w*a
    
    m=0
  
  elseif x>w-w/4 then
  
    b=w-w*a
    
    m=4
  
  else
  
    return 9
    
  end
  
  local tx,ty=x-b,y-c
  
  local t=math.atan((ty)/(tx))/math.pi
  
  if tx<0 then
  
    t=t+1
    
  elseif ty<0 then
  
    t=t+2
  
  end
  
  t=t*2
  
  t=t+.5
  
  if t<0 then t=t+4 end
  
  if 4<t then t=t-4 end
  
  if m==0 then
  
    if t<1 then
    
      return 2
    
    elseif t<2 then
    
      return 4
    
    elseif t<3 then
    
      return 1
    
    elseif t<4 then
    
      return 3
    
    end
  
  else
  
    if t<1 then
    
      return 5
    
    elseif t<2 then
    
      return 6
    
    elseif t<3 then
    
      return 8
    
    elseif t<4 then
    
      return 7
    
    end
  
  end

end

function love.mousepressed(x,y,dx,dy,p)

--function love.touchpressed(id,x,y,dx,dy,p)

  local b=_touchpadButton(x,y,love.graphics.getWidth(),love.graphics.getHeight())
  
  if b==1 then
  
    _bVGamepad[1]=true
  
  elseif b==2 then
  
    _bVGamepad[2]=true
  
  elseif b==3 then
  
    _bVGamepad[3]=true
  
  elseif b==4 then
  
    _bVGamepad[4]=true
  
  elseif b==5 then
  
    _bVGamepad[5]=true
  
  elseif b==6 then
  
    _bVGamepad[6]=true
  
  elseif b==7 then
  
    _bVGamepad[7]=true
  
  elseif b==8 then
  
    _bVGamepad[8]=true
  
  end
  
  _touchpressed(id,x,y,dx,dy,p)
  
end

function love.mousereleased(x,y,dx,dy,p)

--function love.touchreleased(id,x,y,dx,dy,p)
  
  _bVGamepad[1]=false
  
  _bVGamepad[2]=false
  
  _bVGamepad[3]=false
  
  _bVGamepad[4]=false
  
  _bVGamepad[5]=false
  
  _bVGamepad[6]=false
  
  _bVGamepad[7]=false
  
  _bVGamepad[8]=false
  
end

function _clear(r,g,b)

  local w,x,y,z=love.graphics.getColor()

  if r and g and b then

    love.graphics.setColor(r/0xff,g/0xff,b/0xff,1)
  
  else
  
    love.graphics.setColor(0,0,0,1)
  
  end

  love.graphics.rectangle('fill',0,0,960,720)

  love.graphics.setColor(w,x,y,z)

end

SceneTitle={}

SceneTitle.__index=SceneTitle

function SceneTitle:init()
  
  _draw=self.draw
  
  _mousepressed=self.mousepressed
  
  _touchpressed=self.touchpressed
  
  _keypressed=self.keypressed
  
  _gamepadpressed=self.gamepadpressed
  
  love.update=self.update
  
  _gfx={}
  
  --[[ 001 ]] table.insert(_gfx,love.graphics.newImage("resource/Title.png"))
  
  --love.window.setMode(960,720)

  return self

end

function SceneTitle:final()

  _gfx=nil
  
  self.draw=nil
  
  self.mousepressed=nil
  
  self.keypressed=nil
  
  self.gamepadpressed=nil
  
  self.update=nil

  _scene=setmetatable({},SceneSelect):init()
  
end
  
function SceneTitle.draw()

  _clear()

  love.graphics.draw(_gfx[1],0,0)

end
  
function SceneTitle.touchpressed()

  SceneTitle.gamepadpressed()

end
  
function SceneTitle.mousepressed()

  _scene:final()

end
  
function SceneTitle.keypressed() end
  
function SceneTitle.gamepadpressed()

  _gamepadController=12

  _scene:final()
  
end
  
function SceneTitle.update() end

SceneLoading={}

SceneLoading.__index=SceneLoading

function SceneLoading:init(followup,choice)

  self.followup=followup
  
  self.choice=choice

  _draw=self.draw

  love.update=self.update

  _mousepressed=self.mousepressed
  
  _touchpressed=self.touchpressed

  _keypressed=self.keypressed

  _gamepadpressed=self.gamepadpressed

  _fnt={}

  --[[ 001 ]] table.insert(_fnt,love.graphics.newImageFont("resource/KappaFont.png","abcdefghijklmnopqrstuvwxyz0123456789:<> "))

  _frame=0

  return self

end

function SceneLoading:final()

  _draw=nil
  
  love.update=nil
  
  _mousepressed=nil
  
  _touchpressed=nil
  
  _keypressed=nil
  
  _gamepadpressed=nil
  
  _fnt=nil
  
  _frame=nil
  
  _scene=setmetatable({},self.followup):init(string.format("%02d",self.choice))

end

function SceneLoading.draw()

  _clear(0x1e,0x88,0x75)

  love.graphics.setFont(_fnt[1])
  
  local j=40
  
  love.graphics.print("loading",j,640-j)

end

function SceneLoading.touchpressed() end

function SceneLoading.mousepressed() end

function SceneLoading.keypressed() end

function SceneLoading.gamepadpressed() end

function SceneLoading.update()

  if _frame>50 then _scene:final() end
  
  _frame=_frame+1

end

SceneSelect={}

SceneSelect.__index=SceneSelect

function SceneSelect:init()

  _draw=self.draw

  love.update=self.update

  _mousepressed=self.mousepressed
  
  _touchpressed=self.touchpressed

  _keypressed=self.keypressed

  _gamepadpressed=self.gamepadpressed
  
  _fnt={love.graphics.newImageFont("resource/KappaFont.png","abcdefghijklmnopqrstuvwxyz0123456789:<> ")}
  
  self.selection={
  
{

[[
kappa dance
]], -- routine title

1, -- default playback speed

44, -- total number of routine steps

1.1, -- control signal amplitude offset

false, -- control signal wave shape type

},

{

[[
kappa kappa
shake it up
]], -- routine title

.9, -- default playback speed

154, -- total number of routine steps

1.1, -- control signal amplitude offset

false, -- control signal wave shape type

},

{

[[
new routine
]], -- routine title

1, -- default playback speed

43, -- total number of routine steps

1.4, -- control signal amplitude offset

false, -- control signal wave shape type

},

{

[[
new routine
two
]], -- routine title

1, -- default playback speed

48, -- total number of routine steps

1.4, -- control signal amplitude offset

false, -- control signal wave shape type

},

{

[[
new routine
number five
]], -- routine title

1, -- default playback speed

152, -- total number of routine steps

1.4, -- control signal amplitude offset

true, -- control signal wave shape type

},

{

[[
just me
]], -- routine title

1, -- default playback speed

129, -- total number of routine steps

1.4, -- control signal amplitude offset

false, -- control signal wave shape type

},

{

[[
shake it
with passion
]], -- routine title

1, -- default playback speed

77, -- total number of routine steps

1.4, -- control signal amplitude offset

false, -- control signal wave shape type

},

  }
  
  self.choice=7

  return self

end

function SceneSelect:final()

  _draw=nil
  
  love.update=nil
  
  _mousepressed=nil
  
  _touchpressed=nil
  
  _keypressed=nil
  
  _gamepadpressed=nil
  
  _fnt=nil
  
  local p=self.selection[self.choice][2]
  
  _defaultPlaybackSpeed=p
  
  _max=self.selection[self.choice][3]
  
  _ampOffset=self.selection[self.choice][4]
  
  if self.selection[self.choice][5] then
  
    Routine.waveShape=Routine.waveShapeShort
  
  else
  
    Routine.waveShape=Routine.waveShapeLong
  
  end
  
  --assert(p,p)

  _scene=setmetatable({},SceneLoading):init(SceneDance,self.choice)

end

function SceneSelect.draw()

  _clear(0x11,0xad,0xc1)
  
  love.graphics.setFont(_fnt[1])
  
  love.graphics.print("select\n\n".._scene.selection[_scene.choice][1],32,32)

end

function SceneSelect.update() end

function SceneSelect.touchpressed(id,x,y,dx,dy,p)

  local t=_touchpadButton(x,y,love.graphics.getWidth(),love.graphics.getHeight())
  
  local b={

    'dpleft';
    
    'dpright';
    
    'dpup';
    
    'dpdown';
    
    _faceButton.bottom;
    
    _faceButton.left;
    
    _faceButton.right;
    
    _faceButton.top;

  }

  SceneSelect.gamepadpressed(0,b[t])

end

function SceneSelect.mousepressed(x,y,b,t)
  
  if b==1 then

    _scene:xButtonPressed()
  
  end

end

function SceneSelect.keypressed(k,s,r)

  if k=="left" then
  
    _scene:lButtonPressed()
  
  elseif k=="right" then
  
    _scene:rButtonPressed()
  
  end

end

function SceneSelect.gamepadpressed(j,b)

  if b==_faceButton.bottom then

    _scene:xButtonPressed()
    
  elseif b=="dpleft" then
  
    _scene:lButtonPressed()
  
  elseif b=="dpright" then
  
    _scene:rButtonPressed()

  end

end

function SceneSelect:lButtonPressed()

  if 1<self.choice then
  
    self.choice=self.choice-1
  
  end

end

function SceneSelect:rButtonPressed()

  if self.choice<#self.selection then
  
    self.choice=self.choice+1
  
  end

end

function SceneSelect:uButtonPressed() end

function SceneSelect:dButtonPressed() end

function SceneSelect:oButtonPressed() end

function SceneSelect:xButtonPressed()

  _scene:final()

end

function SceneSelect:tButtonPressed() end

function SceneSelect:sButtonPressed() end

SceneDance={}

SceneDance.__index=SceneDance

function SceneDance:init(routineSelection)
  
  _draw=self.draw
  
  _mousepressed=self.mousepressed
  
  _touchpressed=self.touchpressed
  
  _keypressed=self.keypressed
  
  _gamepadpressed=self.gamepadpressed
  
  love.update=self.update

  _frame=0
  
  love.math.setRandomSeed(os.time())

  _singleAction=false
  
  if not _gamepadController then _gamepadController=12 end

  _gfx={}
  
  _sfx={}
  
  _cfx={}
  
  _fnt={}

  --[[ 001 ]] table.insert(_gfx,love.graphics.newImage("resource/sliceAll_KappaDance.png"))
  --[[     ]]   
  --[[ 002 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaRoutine.png"))
  --[[     ]]   
  --[[ 003 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveLeft.png"))
  --[[     ]] 
  --[[ 004 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveRight.png"))
  --[[     ]] 
  --[[ 005 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveUp.png"))
  --[[     ]] 
  --[[ 006 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveDown.png"))
  --[[     ]] 
  --[[     ]] if _singleAction then
  --[[     ]] 
  --[[ 007 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeBack.png"))
  --[[     ]] 
  --[[ 008 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeBack.png"))
  --[[     ]] 
  --[[     ]] else
  --[[     ]] 
  --[[ 007 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeLeft.png"))
  --[[     ]] 
  --[[ 008 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRight.png"))
  --[[     ]] 
  --[[     ]] end
  --[[     ]] 
  --[[ 009 ]] table.insert(_gfx,love.graphics.newImage("resource/Stage.png"))
  --[[     ]] 
  --[[ 010 ]] table.insert(_gfx,love.graphics.newImage("resource/v.png"))
  --[[     ]] 
  --[[ 011 ]] table.insert(_gfx,love.graphics.newImage("resource/x.png"))
  --[[     ]] 
  --[[ 012 ]] table.insert(_gfx,love.graphics.newImage("resource/Title.png"))
  --[[     ]] 
  --[[ 013 ]] table.insert(_gfx,love.graphics.newImage("resource/spicy.png"))
  --[[     ]] 
  --[[ 014 ]] table.insert(_gfx,love.graphics.newImage("resource/SoSpicy.png"))
  --[[     ]]   
  --[[ 015 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveLeftPlaystation.png"))
  --[[     ]] 
  --[[ 016 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveRightPlaystation.png"))
  --[[     ]] 
  --[[ 017 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveUpPlaystation.png"))
  --[[     ]] 
  --[[ 018 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveDownPlaystation.png"))
  --[[     ]] 
  --[[     ]] if _singleAction then
  --[[     ]] 
  --[[ 019 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystation.png"))
  --[[     ]] 
  --[[ 020 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystation.png"))
  --[[     ]] 
  --[[     ]] else
  --[[     ]] 
  --[[ 019 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeLeftPlaystation.png"))
  --[[     ]] 
  --[[ 020 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystation.png"))
  --[[     ]] 
  --[[     ]] end
  --[[     ]] 
  --[[ 021 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveLeftMotionBlur.png"))
  --[[     ]] 
  --[[ 022 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveRightMotionBlur.png"))
  --[[     ]] 
  --[[ 023 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveUpMotionBlur.png"))
  --[[     ]] 
  --[[ 024 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveDownMotionBlur.png"))
  --[[     ]] 
  --[[     ]] if _singleAction then
  --[[     ]] 
  --[[ 025 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeBackMotionBlur.png"))
  --[[     ]] 
  --[[ 026 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeBackMotionBlur.png"))
  --[[     ]] 
  --[[     ]] else
  --[[     ]] 
  --[[ 025 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeLeftMotionBlur.png"))
  --[[     ]] 
  --[[ 026 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightMotionBlur.png"))
  --[[     ]] 
  --[[     ]] end
  --[[     ]] 
  --[[ 027 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaSweat.png"))
  --[[     ]] 
  --[[ 028 ]] table.insert(_gfx,love.graphics.newImage("resource/timeline.png"))
  --[[     ]] 
  --[[ 029 ]] table.insert(_gfx,love.graphics.newImage("resource/blank.png"))
  --[[     ]] 
  --[[ 030 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaCrying.png"))
  --[[     ]] 
  --[[ 031 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaYoinks.png"))
  --[[     ]] 
  --[[ 032 ]] table.insert(_gfx,love.graphics.newImage("resource/blank.png"))
  --[[     ]] 
  --[[ 033 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveLeftPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[ 034 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveRightPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[ 035 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveUpPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[ 036 ]] table.insert(_gfx,love.graphics.newImage("resource/MoveDownPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[     ]] if _singleAction then
  --[[     ]] 
  --[[ 037 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[ 038 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[     ]] else
  --[[     ]] 
  --[[ 037 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeLeftPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[ 038 ]]   table.insert(_gfx,love.graphics.newImage("resource/ShakeRightPlaystationMotionBlur.png"))
  --[[     ]] 
  --[[     ]] end
  --[[     ]]
  --[[ 039 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeft.png"))
  --[[     ]]
  --[[ 040 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRight.png"))
  --[[     ]]
  --[[ 041 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeftPlaystation.png"))
  --[[     ]]
  --[[ 042 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRightPlaystation.png"))
  --[[     ]]
  --[[ 043 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeftMotionBlur.png"))
  --[[     ]]
  --[[ 044 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRightMotionBlur.png"))
  --[[     ]]
  --[[ 045 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeftPlaystationMotionBlur.png"))
  --[[     ]]
  --[[ 046 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRightPlaystationMotionBlur.png"))
  --[[     ]]
  --[[ 047 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaPuppet_spriteSheet.png"))
  --[[     ]]
  --[[ 048 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaPuppetOutline_spriteSheet.png"))
  --[[     ]]
  --[[ 049 ]] table.insert(_gfx,love.graphics.newImage("resource/KappaPuppetShadow_spriteSheet.png"))
  --[[     ]]
  --[[ 050 ]] table.insert(_gfx,love.graphics.newImage("resource/ShakeLeftXbox.png"))
  --[[     ]]
  --[[ 051 ]] table.insert(_gfx,love.graphics.newImage("resource/ShakeRightXbox.png"))
  --[[     ]]
  --[[ 052 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeftXbox.png"))
  --[[     ]]
  --[[ 053 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRightXbox.png"))
  --[[     ]]
  --[[ 054 ]] table.insert(_gfx,love.graphics.newImage("resource/ShakeLeftXboxMotionBlur.png"))
  --[[     ]]
  --[[ 055 ]] table.insert(_gfx,love.graphics.newImage("resource/ShakeRightXboxMotionBlur.png"))
  --[[     ]]
  --[[ 056 ]] table.insert(_gfx,love.graphics.newImage("resource/StepLeftXboxMotionBlur.png"))
  --[[     ]]
  --[[ 057 ]] table.insert(_gfx,love.graphics.newImage("resource/StepRightXboxMotionBlur.png"))
  --[[     ]]
  --[[ 001 ]] table.insert(_sfx,love.audio.newSource("resource/Routines/"..routineSelection.."/Tune.wav","static"))
  --[[     ]]
  --[[ 002 ]] table.insert(_sfx,love.audio.newSource("resource/Routines/"..routineSelection.."/Song.wav","static"))
  --[[     ]] 
  --[[ 001 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager0 Bounced.wav"))
  --[[     ]] 
  --[[ 002 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager1 Bounced.wav"))
  --[[     ]] 
  --[[ 003 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager3 Bounced.wav"))
  --[[     ]] 
  --[[ 004 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager5 Bounced.wav"))
  --[[     ]] 
  --[[ 005 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager2 Bounced.wav"))
  --[[     ]] 
  --[[ 006 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager4 Bounced.wav"))
  --[[     ]] 
  --[[ 007 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager6 Bounced.wav"))
  --[[     ]] 
  --[[ 008 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager7 Bounced.wav"))
  --[[     ]] 
  --[[ 009 ]] table.insert(_cfx,love.sound.newSoundData("resource/Routines/"..routineSelection.."/Micromanager8 Bounced.wav"))
  --[[     ]]
  --[[ 001 ]] table.insert(_fnt,love.graphics.newImageFont("resource/KappaFont.png","abcdefghijklmnopqrstuvwxyz0123456789:<> "))

  _controlMap={
  
  --[[ 001 ]] nil,

  --[[ 002 ]] 002, -- horizontal

  --[[ 000 ]] 003, -- vertical

  --[[ 000 ]] 004, -- shake

  --[[ 000 ]] 008, -- step

  --[[ 000 ]] 005, -- horizontal

  --[[ 000 ]] 006, -- vertical

  --[[ 000 ]] 007, -- shake

  --[[ 009 ]] 009, -- step
  
  }
  
  _controlOrder={{},{},{},{},{},{},{},{},{}}

  --[[ 01 ]] _controlOrder[2][1]={2,1} --  move 1 left  

  --[[ 02 ]] _controlOrder[2][2]={5,1} --  move 2 left  

  --[[ 03 ]] _controlOrder[5][1]={2,2} --  move 1 right 

  --[[ 04 ]] _controlOrder[5][2]={5,2} --  move 2 right 

  --[[ 05 ]] _controlOrder[3][1]={3,1} --  move 1 up    

  --[[ 06 ]] _controlOrder[3][2]={6,1} --  move 2 up    

  --[[ 07 ]] _controlOrder[6][1]={3,2} --  move 1 down  

  --[[ 08 ]] _controlOrder[6][2]={6,2} --  move 2 down  

  --[[ 09 ]] _controlOrder[4][1]={4,1} -- shake 1 left  

  --[[ 10 ]] _controlOrder[4][2]={7,1} -- shake 2 left  

  --[[ 11 ]] _controlOrder[7][1]={4,2} -- shake 1 right 

  --[[ 12 ]] _controlOrder[7][2]={7,2} -- shake 2 right 

  --[[ 13 ]] _controlOrder[8][1]={8,1} --  step 1 left  

  --[[ 14 ]] _controlOrder[8][2]={9,1} --  step 2 left  

  --[[ 15 ]] _controlOrder[9][1]={8,2} --  step 1 right 

  --[[ 16 ]] _controlOrder[9][2]={9,2} --  step 2 right 

  _moveMap={
  
  --[[ 001 ]] nil,
  --[[     ]]
  --[[ 002 ]] nil,
  --[[     ]]
  --[[ 003 ]] {003,003,003}, -- keyboard
  --[[     ]]
  --[[ 004 ]] {004,004,004}, -- keyboard
  --[[     ]]
  --[[ 005 ]] {005,005,005}, -- keyboard
  --[[     ]]
  --[[ 006 ]] {006,006,006}, -- keyboard
  --[[     ]]
  --[[ 007 ]] {007,007,007}, -- keyboard
  --[[     ]]
  --[[ 008 ]] {008,008,008}, -- keyboard
  --[[     ]]
  --[[ 009 ]] {039,039,039}, -- keyboard
  --[[     ]]
  --[[ 010 ]] {040,040,040}, -- keyboard
  --[[     ]]
  --[[ 011 ]] nil,
  --[[     ]]
  --[[ 012 ]] nil,
  --[[     ]]
  --[[ 013 ]] nil,
  --[[     ]]
  --[[ 014 ]] nil,
  --[[     ]]
  --[[ 015 ]] {015,015,015}, -- gamepad
  --[[     ]]
  --[[ 016 ]] {016,016,016}, -- gamepad
  --[[     ]]
  --[[ 017 ]] {017,017,017}, -- gamepad
  --[[     ]]
  --[[ 018 ]] {018,018,018}, -- gamepad
  --[[     ]]
  --[[ 019 ]] {019,050,051}, -- gamepad
  --[[     ]]
  --[[ 020 ]] {020,051,050}, -- gamepad
  --[[     ]]
  --[[ 021 ]] {041,052,053}, -- gamepad
  --[[     ]]
  --[[ 022 ]] {042,053,052}, -- gamepad
  --[[     ]]
  --[[ 023 ]] {021,021,021}, -- keyboard blur
  --[[     ]]
  --[[ 024 ]] {022,022,022}, -- keyboard blur
  --[[     ]]
  --[[ 025 ]] {023,023,023}, -- keyboard blur
  --[[     ]]
  --[[ 026 ]] {024,024,024}, -- keyboard blur
  --[[     ]]
  --[[ 027 ]] {025,025,025}, -- keyboard blur
  --[[     ]]
  --[[ 028 ]] {026,026,026}, -- keyboard blur
  --[[     ]]
  --[[ 029 ]] {043,043,043}, -- keyboard blur
  --[[     ]]
  --[[ 030 ]] {044,044,044}, -- keyboard blur
  --[[     ]]
  --[[ 031 ]] nil,
  --[[     ]]
  --[[ 032 ]] nil,
  --[[     ]]
  --[[ 033 ]] nil,
  --[[     ]]
  --[[ 034 ]] nil,
  --[[     ]]
  --[[ 035 ]] {033,033,033}, -- gamepad blur
  --[[     ]]
  --[[ 036 ]] {034,034,034}, -- gamepad blur
  --[[     ]]
  --[[ 037 ]] {035,035,035}, -- gamepad blur
  --[[     ]]
  --[[ 038 ]] {036,036,036}, -- gamepad blur
  --[[     ]]
  --[[ 039 ]] {037,054,055}, -- gamepad blur
  --[[     ]]
  --[[ 040 ]] {038,055,054}, -- gamepad blur
  --[[     ]]
  --[[ 041 ]] {045,056,057}, -- gamepad blur
  --[[     ]]
  --[[ 042 ]] {046,057,056}, -- gamepad blur
  --[[     ]]
  --[[ 043 ]] nil,
  --[[     ]]
  --[[ 044 ]] nil,
  --[[     ]]
  --[[ 045 ]] nil,
  --[[     ]]
  --[[ 046 ]] nil,
  --[[     ]]
  --[[ 047 ]] nil,
  --[[     ]]
  --[[ 048 ]] nil,
  --[[     ]]
  --[[ 049 ]] nil,
  --[[     ]]
  --[[ 050 ]] nil,
  
  }

  --love.window.setMode(960,720)
  
  _blossom=setmetatable({},Blossom):init()
  
  _routine=setmetatable({},Routine):init()
  
  _feedback=setmetatable({},Feedback):init()
  
  _pauseMenu=setmetatable({},PauseMenu):init()
  
  _state=0
  
  _lastControlPosition={}
  
  _lastControlPositionUpdate={}
  
  _playbackSpeed=0
  
  if not _defaultPlaybackSpeed then _defaultPlaybackSpeed=1 end
  
  _down=75
  
  _start()
  
  return self

end

function SceneDance.draw()

  if _state==1 then

    _clear(0x7f,0x7f,0x7f)
    
    love.graphics.draw(_gfx[9],0,0)
    
    _blossom:draw()
    
    _routine:draw()
    
    _feedback:draw()
    
    _pauseMenu:draw()
    
  else
  
    love.graphics.draw(_gfx[12],0,0)
  
  end

  _frame=_frame+1

end

function SceneDance.touchpressed(id,x,y,dx,dy,p)

  local t=_touchpadButton(x,y,love.graphics.getWidth(),love.graphics.getHeight())
  
  local b={

    'dpleft';
    
    'dpright';
    
    'dpup';
    
    'dpdown';
    
    _faceButton.right;
    
    _faceButton.bottom;
    
    _faceButton.top;
    
    _faceButton.left;
    
    'start';

  }

  SceneDance.gamepadpressed(0,b[t])

end

function SceneDance.mousepressed(x,y,b,t)
  
  if _pauseMenu.active then
    
    _pauseMenu:mousePressed(x,y,b,t)
    
    return
  
  end

  if _playbackSpeed==0 then
    
    if _state==1 then
    
      _blossom:mousePressed(x,y,b,t)
      
      _routine:mousePressed(x,y,b,t)
    
      _pauseMenu:mousePressed(x,y,b,t)
      
      if _routine:finished() then
      
        love.event.quit"restart"
      
      end
    
    else
    
      _start()
    
    end
      
  elseif _playbackSpeed<0 and _playbackSpeed==-(_down-1) then
    
    love.event.quit"restart"

  end

end

function SceneDance.keypressed(k,s,r)
  
  if _pauseMenu.active then
      
    _pauseMenu:keyPressed(k,s,r)
    
    return
  
  end

  if _playbackSpeed==0 then
    
    if _state==1 then
    
      _blossom:keyPressed(k,s,r)
    
      _routine:keyPressed(k,s,r)
      
      _pauseMenu:keyPressed(k,s,r)
    
    end

  end

end

function SceneDance.gamepadpressed(j,b)
  
  if _pauseMenu.active then
  
    _pauseMenu:gamepadPressed(j,b)
    
    return
  
  end

  if _playbackSpeed==0 then
    
    if _state==1 then
    
      _blossom:gamepadPressed(j,b)
    
      _routine:gamepadPressed(j,b)
      
      _pauseMenu:gamepadPressed(j,b)
      
      if _routine:finished() then
      
        love.event.quit"restart"
      
      end
    
    else
    
      _start()
    
    end
      
  elseif _playbackSpeed<0 and _playbackSpeed==-(_down-1) then
    
    love.event.quit"restart"
  
  end

end

function SceneDance.update(t)

  if _state==1 then
      
    _pauseMenu:update(t)

    if _playbackSpeed==0 then _routine:update(t) end
    
    local down=_down
    
    if _playbackSpeed<0 and _playbackSpeed>-(down-1) then
    
      _playbackSpeed=_playbackSpeed-1
      
      _sfx[1]:setPitch(_defaultPlaybackSpeed+_playbackSpeed/down*_defaultPlaybackSpeed)
      
    end
    
  end
    
end

function _controlRemap(p,s)

  return _controlOrder[p][s][1],_controlOrder[p][s][2]

end

function _start()

  _state=1
  
  _sfx[1]:play()
  
  _sfx[2]:play()
  
  _sfx[1]:setPitch(_defaultPlaybackSpeed)
  
  ---[[debug]]_fail()
  
  ---[[debug]]_routine:setProgress(44/100)

end

function _fail()

  _playbackSpeed=-1

end

Blossom={}

Blossom.__index=Blossom

function Blossom:init()

  self.shaking=false
  
  self.hopping=false
  
  self.approach=0
  
  self.flip=1
  
  self.x=480
  
  self.y=225
  
  self.xOriginal=self.x
  
  self.yOriginal=self.y
  
  self.stageX=2
  
  self.stageY=1
  
  self.stageXMin=0
  
  self.stageYMin=0
  
  self.stageXMax=4
  
  self.stageYMax=2
  
  self.height=0
  
  self.slip=0
  
  self.spriteYoinksOffset=30
  
  self.spriteYoinksEnable=0
  
  self.yoinks=0
  
  self.invincible=false
  
  self.mover=setmetatable({},Mover):init()

  return self

end

function Blossom:yoinksThat()

  self.yoinks=100
  
  _sfx[2]:setVolume(0)

end

function Blossom:spriteYoinksEnabled()

  if self.yoinks>0 then return 1
  
  else
  
    _sfx[2]:setVolume(1)
  
    return 0
  
  end

end

function Blossom:draw()

  -- REDOING BLOSSOM DRAW 202610220649
  -- HERE ARE THE DEPENDENCIES FOR THE OLD FUNCTION:
  -- self.yoinks
  -- self.height
  -- self.x
  -- self.flip
  -- self.y
  -- self.hopping
  -- self.here
  -- self.spriteYoinksOffset
  -- self.approach
  -- self.shaking
  -- self.slip



  if self.yoinks>0 then self.yoinks=self.yoinks-1 end
  
  local height=-math.sin(math.pi*(self.height/15))*64

  if _playbackSpeed<0 then
  
    local f=math.floor(_frame/7)%2
    
    local g=(math.abs(math.floor(_frame/3)%4-2))
    
    --local g=math.floor(_frame/5)%2
  
    local quad=love.graphics.newQuad(200*f,0,200,200,400,200)
  
    love.graphics.draw(_gfx[30],quad,g+self.x-self.flip*100,self.y+height,0,self.flip,1)
  
    return
  
  end
  
  local distance
  
  local speed=8

  if self.hopping then
  
    self.height=self.height+1
      
    
    
    if self.here then
      
      local f,a=0,0
      
      self.mover:render(a,self:spriteYoinksEnabled(),self.spriteYoinksOffset,self.x,self.y,self.flip,height,true)
      
      if self.height>12 then
    
        self.hopping=false
        
        self.here=false
        
        self.height=0
    
      end
      
      return
    
    end
  
    if self.approach==0 then
    
      

      if not self.here then self.x=self.x+self.flip*speed end
      
      local f,a=0,0
      
      self.mover:render(a,self:spriteYoinksEnabled(),self.spriteYoinksOffset,self.x,self.y,self.flip,height,true)
      
    else
    
    
      
      self.y=self.y+self.approach*speed
      
      local f,a=0,0
      
      self.mover:render(a,self:spriteYoinksEnabled(),self.spriteYoinksOffset,self.x,self.y,self.flip,height,true)
    
    end
    
    local grid=96
  
    if (self.y-self.yOriginal)%grid==0 and (self.x-self.xOriginal)%grid==0 then
    
        self.hopping=false
        
        self.here=false
        
        self.height=0
    
    end
  
  else

    if self.shaking then
    
      local a,si
      
      si=_sfx[1]:tell("samples")
      
      a=0
      
      local pChannel,sChannel = 1,1
      
      a=_cfx[pChannel]:getSample(si,sChannel)
      
      --[[ -- DEBUG CONTROL SIGNAL 0
      
      love.graphics.setColor(1,0,0,1)
      
      love.graphics.rectangle("line",96,256+32*0,2*64,16)
      
      love.graphics.rectangle("fill",96,256+32*0,a*64,16)
      
      love.graphics.setColor(1,1,1,1)
      
      --]] -- DEBUG CONTROL SIGNAL 0
      
      a=(a+1)/2
      
      --[[ -- DEBUG CONTROL SIGNAL 0
      
      love.graphics.setColor(0,1,0,1)
      
      love.graphics.rectangle("line",96,256+32*1,2*64,16)
      
      love.graphics.rectangle("fill",96,256+32*1,a*64,16)
      
      love.graphics.setColor(1,1,1,1)
      
      --]] -- DEBUG CONTROL SIGNAL 0
      
      local f=math.floor(a*6)%6
      
      local offset=4
      
      f=f+offset
      
      if f>=6 then f=f-6 end
      
      local flip=self.flip
      
      --[[ -- DEBUG CONTROL SIGNAL 0
      
      love.graphics.setColor(0,0,1,1)
      
      love.graphics.rectangle("line",96,256+32*2,2*64,16)
      
      love.graphics.rectangle("fill",96,256+32*2,a*64,16)
      
      love.graphics.setColor(1,1,1,1)
      
      --]] -- DEBUG CONTROL SIGNAL 0
      
      self.mover:render(a,self:spriteYoinksEnabled(),self.spriteYoinksOffset,self.x,self.y,self.flip,height)
      
    else
    
      local f,a=0,0
      
      local flip=self.flip
      
      self.mover:render(a,self:spriteYoinksEnabled(),self.spriteYoinksOffset,self.x,self.y,self.flip,height,true)
    
    end
  
  end

  if self.slip>0 and self.slip<4 then
  
    for i=1,self.slip do
    
      if i>3 then break end

      love.graphics.draw(_gfx[27],-144+self.x+i*32,self.y+height)
  
    end
  
  end

end

function Blossom:mousePressed(x,y,b,t)

  if _singleAction and (b==1 or b==2) then
  
    self:shakeBack()
    
    return
  
  end

  if b==1 then
  
    self:shakeLeft()
  
  elseif b==2 then
  
    self:shakeRight()
    
  elseif b==4 then
  
    self:stepLeft()
    
  elseif b==5 then
  
    self:stepRight()
  
  end

end

function Blossom:shakeLeft()
  
  self.mover.moveType=1
  
  self.flip=-self.flip
  
  self.shaking=true

end

function Blossom:shakeRight()
  
  self.mover.moveType=2
  
  self.flip=-self.flip
  
  self.shaking=true

end

function Blossom:stepLeft()
  
  self.mover.moveType=3
  
  self.flip=-self.flip
  
  self.shaking=true

end

function Blossom:stepRight()
  
  self.mover.moveType=4
  
  self.flip=-self.flip
  
  self.shaking=true

end

function Blossom:shakeBack()
  
  self.flip=-self.flip
  
  self.shaking=true

end

function Blossom:hopLeft()

  self.flip=-1
  
  self.shaking=false
  
  self.hopping=true
  
  self.approach=0

end

function Blossom:hopRight()


  
  self.flip=1
  
  self.shaking=false
  
  self.hopping=true
  
  self.approach=0

end

function Blossom:hopUp()

  self.shaking=false
  
  self.hopping=true
  
  self.approach=-1

end

function Blossom:hopDown()
  
  self.shaking=false
  
  self.hopping=true
  
  self.approach=1

end

function Blossom:hopHere()

  self.shaking=false
  
  self.hopping=true
  
  self.approach=0
  
  self.here=true

end

function Blossom:keyPressed(k,s,r)

  if self.hopping then return end

  if k=="left" then
  
    if not self.hopping then self.stageX=self.stageX-1 end
  
    if self.stageX>=self.stageXMin then
    
      self:hopLeft()
    
    else
    
      self:hopHere()
    
      self.stageX=self.stageXMin
    
    end
  
  elseif k=="right" then
  
    if not self.hopping then self.stageX=self.stageX+1 end
  
    if self.stageX<=self.stageXMax then
    
      self:hopRight()
    
    else
    
      self:hopHere()
    
      self.stageX=self.stageXMax
    
    end
  
  elseif k=="up" then
  
    if not self.hopping then self.stageY=self.stageY-1 end
  
    if self.stageY>=self.stageYMin then
    
      self:hopUp()
    
    else
    
      self:hopHere()
    
      self.stageY=self.stageYMin
    
    end
  
  elseif k=="down" then
  
    if not self.hopping then self.stageY=self.stageY+1 end
  
    if self.stageY<=self.stageYMax then
    
      self:hopDown()
    
    else
    
      self:hopHere()
    
      self.stageY=self.stageYMax
    
    end
  
  end

end

function Blossom:gamepadPressed(j,b)

  if self.hopping then return end

  if b=="dpleft" then
  
    if not self.hopping then self.stageX=self.stageX-1 end
  
    if self.stageX>=self.stageXMin then
    
      self:hopLeft()
    
    else
    
      self:hopHere()
    
      self.stageX=self.stageXMin
    
    end
  
  elseif b=="dpright" then
  
    if not self.hopping then self.stageX=self.stageX+1 end
  
    if self.stageX<=self.stageXMax then
    
      self:hopRight()
    
    else
    
      self:hopHere()
    
      self.stageX=self.stageXMax
    
    end
  
  elseif b=="dpup" then
  
    if not self.hopping then self.stageY=self.stageY-1 end
  
    if self.stageY>=self.stageYMin then
    
      self:hopUp()
    
    else
    
      self:hopHere()
    
      self.stageY=self.stageYMin
    
    end
  
  elseif b=="dpdown" then
  
    if not self.hopping then self.stageY=self.stageY+1 end
  
    if self.stageY<=self.stageYMax then
    
      self:hopDown()
    
    else
    
      self:hopHere()
    
      self.stageY=self.stageYMax
    
    end
  
  end

  if _singleAction and (b==_faceButton.bottom or b==_faceButton.left or b==_faceButton.right or b==_faceButton.top) then
  
    self:shakeBack()
    
    return
  
  end

  if b==_faceButton.bottom then
  
    self:shakeLeft()
  
  elseif b==_faceButton.right then
  
    self:shakeRight()
    
  elseif b==_faceButton.left then
  
    self:stepLeft()
    
  elseif b==_faceButton.top then
  
    self:stepRight()
  
  end

end

function Blossom:oops()

  if not self.invincible then
  
    self:yoinksThat()
    
    self.slip=self.slip+1
    
    if _playbackSpeed==0 and self.slip>3 then
    
      _fail()
    
    end
  
  end

end

function Blossom:recover()

  if self.slip>0 then
  
    self.slip=self.slip-1
    
  end

end

Routine={}

Routine.__index=Routine

function Routine:init()

  self.score=0
  
  if not _max then _max=154 end
  
  self.lock=0
  
  self.cool=16
  
  self.snapToBeat=true
  
  self.stepPass=false
  
  self.range=7
  
  self.rangeOffset=0
  
  if not _ampOffset then _ampOffset=1 end

  return self

end

function Routine:checkMoveLeft()

  local a,b,si
  
  si=_sfx[1]:tell("samples")
  
  a=0
  
  local pChannel,sChannel=_controlMap[2],1
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  a=_cfx[pChannel]:getSample(si,sChannel)
  
  a=math.abs(a*100+self.rangeOffset)
  
  b=0
  
  local pChannel,sChannel=_controlMap[2+4],1
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  b=_cfx[pChannel]:getSample(si,sChannel)
  
  b=math.abs(b*100+self.rangeOffset)
  
  if a<self.range or b<self.range then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkMoveRight()

  local a,b,si
  
  si=_sfx[1]:tell("samples")
  
  a=0
  
  local pChannel,sChannel=_controlMap[2],2
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  a=_cfx[pChannel]:getSample(si,sChannel)
  
  a=math.abs(a*100+self.rangeOffset)
  
  b=0
  
  local pChannel,sChannel=_controlMap[2+4],2
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  b=_cfx[pChannel]:getSample(si,sChannel)
  
  b=math.abs(b*100+self.rangeOffset)
  
  if a<self.range or b<self.range then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkMoveUp()

  local a,b,si
  
  si=_sfx[1]:tell("samples")
  
  a=0
  
  local pChannel,sChannel=_controlMap[3],1
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  a=_cfx[pChannel]:getSample(si,sChannel)
  
  a=math.abs(a*100+self.rangeOffset)
  
  b=0
  
  local pChannel,sChannel=_controlMap[3+4],1
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  b=_cfx[pChannel]:getSample(si,sChannel)
  
  b=math.abs(b*100+self.rangeOffset)
  
  if a<self.range or b<self.range then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkMoveDown()

  local a,b,si
  
  si=_sfx[1]:tell("samples")
  
  a=0
  
  local pChannel,sChannel=_controlMap[3],2
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  a=_cfx[pChannel]:getSample(si,sChannel)
  
  a=math.abs(a*100+self.rangeOffset)
  
  b=0
  
  local pChannel,sChannel=_controlMap[3+4],2
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  b=_cfx[pChannel]:getSample(si,sChannel)
  
  b=math.abs(b*100+self.rangeOffset)
  
  if a<self.range or b<self.range then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkShake(channel,augment)

  if not augment then augment=0 end

  local a,b,si
  
  si=_sfx[1]:tell("samples")
  
  a=0
  
  local pChannel,sChannel=_controlMap[augment+4],channel
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  a=_cfx[pChannel]:getSample(si,sChannel)
  
  a=math.abs(a*100+self.rangeOffset)
  
  b=0
  
  local pChannel,sChannel=_controlMap[augment+4+4],channel
  
  pChannel,sChannel=_controlRemap(pChannel,sChannel)
  
  b=_cfx[pChannel]:getSample(si,sChannel)
  
  b=math.abs(b*100+self.rangeOffset)
  
  if a<self.range or b<self.range then
  
    return true
    
  else
  
    return false
  
  end

end

function Routine:checkShakeLeft()
  
  if self:checkShake(1) then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkShakeRight()
  
  if self:checkShake(2) then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkStepLeft()
  
  if self:checkShake(1,1) then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkStepRight()
  
  if self:checkShake(2,1) then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:checkShakeBack()
  
  if self:checkShake(1) or self:checkShake(2) then
  
    self.score=self.score+1
    
    self.stepPass=true
    
    _feedback:pass()
    
  else
  
    if not self.stepPass then _feedback:fail() end
    
    self.stepPass=true
  
  end

end

function Routine:round(n)

  if n-math.floor(n)<.5 then
  
    return math.floor(n)
  
  else
  
    return math.ceil(n)
  
  end

end

function Routine:waveShapeLong(x)

  local pow=math.pow
  local sin=math.sin
  local pi=math.pi
  local floor=math.floor
  local tanh=math.tanh
  
  return
      (
      self:round(tanh(  pow(2,64)*sin(16*pi*(x-.21875)-pi/2)  ))
                *tanh(          3.5*sin(16*pi*(x-.21875)     )  )
      -2*floor((((x-.21875)*8)+0.25)*2)
      )/(-32)+0.21875

end

function Routine:waveShapeShort(x)

  local pow=math.pow
  local sin=math.sin
  local pi=math.pi
  local floor=math.floor
  local tanh=math.tanh
  
  local w=.1875
  
  return
      (
      self:round(tanh(  pow(2,64)*sin(8*pi*(x-w)-pi/2)  ))
                *tanh(          3*sin(8*pi*(x-w)     )  )
      -2*floor((((x-w)*4)+0.25)*2)
      )/(-16)+w

end

Routine.waveShape=Routine.waveShapeLong

function Routine:debugDrawWaveShape()

  local xo,yo=64,64

  local r,g,b,a=love.graphics.getColor()

  love.graphics.setColor(1,0,0,1)

  for x=1,0,-.01 do
  
    --love.graphics.points(x,self:waveShape(x))
    
    local xa=128
    
    local ya=8
    
    local x=xo+(x)*xa
    
    local y=yo+(self:waveShape(x))*ya
    
    love.graphics.circle("fill",x,y,1)
  
  end
  
  love.graphics.setColor(r,g,b,a)

end

function Routine:draw()

  local aB,siB
  
  siB=_sfx[1]:tell("samples")
  
  aB=0
  
  local pChannel,sChannel = 1,1
  
  aB=_cfx[pChannel]:getSample(siB,sChannel)
  
  aB=(aB+1)/2
  
  aB=math.sin(math.pi*(aB+1))*22
  
  aBY=0
  
  local pChannel,sChannel = 1,1
  
  aBY=_cfx[pChannel]:getSample(siB,sChannel)
  
  aBY=(aBY+1)/2
  
  aBY=-math.sin(math.pi*(aBY))*11
  
  

  if self.lock>0 then self.lock=self.lock-1 end

  love.graphics.setLineWidth(64)

  love.graphics.setColor(0x6a/0xff,0x37/0xff,0x71/0xff,0xff/0xff)

  local y=64
  
  local x=32

  local percentage=self.score/_max
  
  if percentage>1 then percentage=1 end
  

  local width=(960-x*2)*percentage

  love.graphics.line(x,y,x+(960-x*2),y)

  love.graphics.setColor(0xf9/0xff,0x92/0xff,0x52/0xff,0xff/0xff)
  
  love.graphics.line(x,y,x+width,y)
  
  love.graphics.setLineWidth(1)
  
  love.graphics.setColor(1,1,1,1)
  
  
  
  

  
  
  

  love.graphics.draw(_gfx[2],0,0)
  
  
  
  self:drawMoves()
  
  self:drawTimeline()
  
  if self:finished() then
  
    local spicy=math.floor(percentage*4)+1
    
    if spicy>5 then spicy=5 end
    
    for i=1,spicy do
    
      love.graphics.draw(_gfx[13],-50+125*i,24)
    
    end
    
    love.graphics.draw(_gfx[14],160,382)
  
  end

end

function Routine:drawMoves()
  
  local limit=.5

  local bottomPosition=580-17
  
  local xOffset=20-1080
  
  local moveWidth=1080*2

  local a,si
  
  si=_sfx[1]:tell("samples")
  
  if _playbackSpeed==0 then
  
    local max=16
  
    for i=0,max-1 do
    
      ---[[debug]]if i>12 then break end
    
      local blur,blurOffset=0,0
    
      a=0
    
      local n=2+math.floor(i/2)
      
      local c=1
      
      if i%2~=0 then c=2 end
      
      local pChannel,sChannel=_controlMap[n],c
      
      pChannel,sChannel=_controlRemap(pChannel,sChannel)
    
      a=_cfx[pChannel]:getSample(si,sChannel)
      
      if self.snapToBeat then
      
        a=a*_ampOffset
        
        a=a+.025
      
      end
      
      a=(a+1)/2
      
      if self.snapToBeat then
      
        a=self:waveShape(a)
      
      end
      
      xPosition=a*moveWidth+xOffset
      
      if self.snapToBeat and _lastControlPosition[max+1+i] and math.abs(xPosition-_lastControlPosition[i+1+max])>6 then
      
        blur,blurOffset=20,6
        
      end
      
      if xPosition>-125 and xPosition<900 then
      
        if _lastControlPosition[max+1+i] and (xPosition-_lastControlPosition[i+1+max])<limit then
    
          love.graphics.draw(_gfx[_moveMap[blur+_gamepadController+3+(i%(max/2))][_gamepadCurrentType]],xPosition,bottomPosition-blurOffset)

        end
    
      end
    
      _lastControlPosition[i+1+max]=_lastControlPosition[i+1]
    
      _lastControlPosition[i+1]=xPosition
    
    end
  
  end
  
end

function Routine:mousePressed(x,y,b,t)

  if self.lock>0 then return end

  self.lock=self.cool
  
  if _singleAction and (b==1 or b==2) then
  
    self:checkShakeBack()
    
    return
  
  end

  if b==1 then
  
    self:checkShakeLeft()
  
  elseif b==2 then
  
    self:checkShakeRight()
    
  elseif b==4 then
  
    self:checkStepLeft()
    
  elseif b==5 then
  
    self:checkStepRight()
  
  end

end

function Routine:keyPressed(k,s,r)

  if self.lock>0 then return end

  self.lock=self.cool

  if k=="left" then
  
    self:checkMoveLeft()
  
  elseif k=="right" then
  
    self:checkMoveRight()

  elseif k=="up" then
  
    self:checkMoveUp()
  
  elseif k=="down" then
  
    self:checkMoveDown()
  
  end
  
end

function Routine:gamepadPressed(j,b)

  if self.lock>0 then return end

  self.lock=self.cool

  if b=="dpleft" then
  
    self:checkMoveLeft()
  
  elseif b=="dpright" then
  
    self:checkMoveRight()

  elseif b=="dpup" then
  
    self:checkMoveUp()
  
  elseif b=="dpdown" then
  
    self:checkMoveDown()
  
  end
  
  if _singleAction and (b==_faceButton.bottom or b==_faceButton.left or b==_faceButton.right or b==_faceButton.top) then
  
    self:checkShakeBack()
    
    return
  
  end

  if b==_faceButton.bottom then
  
    self:checkShakeLeft()
  
  elseif b==_faceButton.left then
  
    self:checkStepLeft()
  
  elseif b==_faceButton.right then
  
    self:checkShakeRight()
  
  elseif b==_faceButton.top then
  
    self:checkStepRight()
  
  end

end

function Routine:update(t)

  local a,si
  
  si=_sfx[1]:tell("samples")
  
  local max=16

  for i=0,max-1 do
  
    a=0
  
    local n=2+math.floor(i/2)
    
    local c=1
    
    if i%2~=0 then c=2 end
    
    local pChannel,sChannel=_controlMap[n],c
    
    pChannel,sChannel=_controlRemap(pChannel,sChannel)
    
    a=_cfx[pChannel]:getSample(si,sChannel)
    
    a=a*100+self.rangeOffset
    
    -- for each control signal, checking to see if the last position 
    -- is in range and the current position is out of range
    
    if _lastControlPositionUpdate[i+1] and _lastControlPositionUpdate[i+1]>-self.range and a<-self.range then
    
      if not self.stepPass then
      
        _feedback:fail()
      
      else
      
        self.stepPass=false
      
      end
    
    end
  
    _lastControlPositionUpdate[i+1+max]=_lastControlPositionUpdate[i+1]

    _lastControlPositionUpdate[i+1]=a
  
  end

end

function Routine:drawTimeline()

  local p=self:progress()
  
  if p==0 then p=1 end
  
  local x=p*896-70
  
  love.graphics.draw(_gfx[28],x,23)

end

function Routine:progress()

  local s=_sfx[1]
  
  return s:tell()/s:getDuration()

end

function Routine:setProgress(p)

  _sfx[1]:seek(_sfx[1]:getDuration()*p)

end

function Routine:finished()
  
  local p=self:progress()

  return (p==0 or p==1) and not _sfx[1]:isPlaying()

end

Feedback={}

Feedback.__index=Feedback

function Feedback:init()

  self.grade=0
  
  self.wait=15

  return self
  
end

function Feedback:pass()

  self.grade=self.wait
  
  _blossom:recover()

end

function Feedback:fail()

  self.grade=-self.wait
  
  _blossom:oops()

end

function Feedback:draw()

    if not _routine:finished() then

    if self.grade>0 then
    
      love.graphics.draw(_gfx[10],-16,350)
    
    elseif self.grade<0 then
    
      love.graphics.draw(_gfx[11],-32,350)
    
    end
  
  end
  
  if self.grade<0 then
  
    self.grade=self.grade+1
    
  elseif self.grade>0 then
  
    self.grade=self.grade-1
    
  end

end

PauseMenu={}

PauseMenu.__index=PauseMenu

function PauseMenu:init()

  self.active=false
  
  self.debug=0

  return self

end

function PauseMenu:update(t)

end

function PauseMenu:draw()

  if self.active then
  
    _clear(0x60,0x6c,0x81)
  
    love.graphics.setFont(_fnt[1])
    
    local s=
        '    pause'..                                           '\n'..
                                                                '\n'..
        '] offset: '..tostring(_routine.rangeOffset)..' ['..      '\n'..
                                                                '\n'..
        '}  range: ' ..tostring(_routine.range)..     ' {'..      '\n'..
--                                                              '\n'..
--      ' voice:'..                                             '\n'..
        ''

    --s=string.gsub(s,']','>')
    --
    --s=string.gsub(s,'[','<')
    --
    --s=string.gsub(s,'}','>')
    --
    --s=string.gsub(s,'{','<')
    
    love.graphics.print(s,40,56)
  
  end

end

function PauseMenu:mousePressed(x,y,b,t)

end

function PauseMenu:keyPressed(k,s,r)

  if k=="return" then
  
    --if _playbackSpeed==0 then
    --
    --  --print("_pauseMenu.debug=="..self.debug)
    --
    --  --_sfx[1]:pause()
    --
    --  if not self.active then _sfx[1]:pause() end
    --  
    --  if self.active then _sfx[1]:play() end
    --  
    --  self.active=not self.active
    --  
    --  self.debug=self.debug+1
    --
    --end
    
    self:flip()
    
  end

end

function PauseMenu:gamepadPressed(j,b)

  if b=="start" then
  
    self:flip()
    
  end

end

function PauseMenu:flip()
  
    if _playbackSpeed==0 then
    
      --print("_pauseMenu.debug=="..self.debug)
  
      --_sfx[1]:pause()
    
      if not self.active then _sfx[1]:pause() end
      
      if self.active then _sfx[1]:play() end
      
      self.active=not self.active
      
      self.debug=self.debug+1
    
    end



end

RoutineSelect={}

RoutineSelect.__index=RoutineSelect

function RoutineSelect:init()

  return self
  
end

function RoutineSelect:draw()

end

function RoutineSelect:mousePressed(x,y,b,t)

end

function RoutineSelect:keyPressed(k,s,r)

end

function RoutineSelect:gamepadPressed(j,b)

end

Mover={}

Mover.__index=Mover

function Mover:init()

  self.moveType=1

  return self

end

function Mover:renderOld(a,spriteYoinksEnabled,spriteYoinksOffset,x,y,flip,height)

  a=a*8%1

  local f=math.floor(a*6)%6
  
  local offset=4
  
  f=f+offset
  
  if f>=6 then f=f-6 end
  
  --assert(spriteYoinksEnabled~=1)

  local quad=love.graphics.newQuad(200*f,0,200,200,1200,200)
    
  love.graphics.draw(_gfx[spriteYoinksEnabled*spriteYoinksOffset+1],quad,x-flip*100,y+height,0,flip,1)

end

function Mover:renderNew(a,spriteYoinksEnabled,spriteYoinksOffset,x,y,flip,height,idle)

  --[[ -- DEBUG CONTROL SIGNAL 0
  
  love.graphics.setColor(1,1,0,1)
  
  love.graphics.rectangle("line",96,256+32*3,2*64,16)
  
  love.graphics.rectangle("fill",96,256+32*3,a*64,16)
  
  love.graphics.setColor(1,1,1,1)
  
  --]] -- DEBUG CONTROL SIGNAL 0

  --a=a*4%1
  
  --[[ -- DEBUG CONTROL SIGNAL 0
  
  love.graphics.setColor(0,1,1,1)
  
  love.graphics.rectangle("line",96,256+32*4,2*64,16)
  
  love.graphics.rectangle("fill",96,256+32*4,a*64,16)
  
  love.graphics.setColor(1,1,1,1)
  
  --]] -- DEBUG CONTROL SIGNAL 0
  
  a=a*2
  
  --[[ -- DEBUG CONTROL SIGNAL 0
  
  love.graphics.setColor(1,0,1,1)
  
  love.graphics.rectangle("line",96,256+32*5,2*64,16)
  
  love.graphics.rectangle("fill",96,256+32*5,a*64,16)
  
  love.graphics.setColor(1,1,1,1)
  
  --]] -- DEBUG CONTROL SIGNAL 0

  local xo,yo=0,-85

  local max=5
  
  --a=a/4
  
  local movement={
  
    { -- DanceMoveKappaGroove

      { -- HandRight
      
        math.tanh(math.pow(2,1.75)*math.sin(math.pi*(a*4)))*10;
        
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(a*4))))*9;
        
      };
      
      { -- HandLeft
      
        math.tanh(math.pow(2,1.75)*math.sin(math.pi*(a*4)))*10;
        
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(a*4))))*9;
        
      };
      
      {-- Head
      
        0;
      
      
        5+
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(a*4))))*12;
        
      };
      
      { -- Trunk 
      
        math.tanh(math.pow(2,1.75)*math.sin(math.pi*(a*4)))*20;
        
        4+
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(a*4))))*9;
        
      };
      
      { -- FootRight
      
        math.tanh(math.pow(2,1.75)*math.sin(math.pi*(a*4)))*3;
        
        0;
        
      };
      
      { -- FootLeft
      
        math.tanh(math.pow(2,1.75)*math.sin(math.pi*(a*4)))*3;
        
        0;
        
      };
    
    };
  
    { -- DanceMoveKappaWhirl

      { -- HandRight
      
        -60+
        math.tanh(math.pow(2,2)*math.sin(math.pi*(2*a)))*40+
        math.sin(math.pi*(  4*a*3))*8;
        
        math.cos(math.pi*(4*a*3))*16;
        
      };
      
      { -- HandLeft
      
         60+
        math.tanh(math.pow(2,2)*math.sin(math.pi*(2*a)))*40+
        math.sin(math.pi*(1+4*a*3))*8;
        
        math.cos(math.pi*(1+4*a*3))*16;
        
      };
      
      { -- Head
      
        0;
      
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(4*a))))*12;
        
      };
      
      { -- Trunk
      
        math.tanh(math.pow(2,2)*math.sin(math.pi*(2*a+1)))*14;
      
        -math.tanh(math.pow(2,1.75)*math.abs(math.sin(math.pi*(4*a))))*9;
        
      };
      
      { -- FootRight
      
        0;
        
        0;
        
      };
      
      { -- FootLeft
      
        0;
        
        0;
        
      };
    
    };

    { -- DanceMoveKappaBounce

      { -- HandRight
      
        math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4)))*5;
      
        8+math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*3;
        
      };
      
      { -- HandLeft
      
        math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4)))*5;
      
        8+math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*3;
        
      };
      
      { -- Head
      
        math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4)))*20;
      
        math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*12;
        
      };
      
      { -- Trunk
      
        math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4)))*5;
      
        math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*3;
        
      };
      
      { -- FootRight
      
        math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*8;
        
        0;
        
      };
      
      { -- FootLeft
      
        -math.abs(math.tanh(math.pow(2,2)*math.sin(math.pi*(a*4))))*8;
        
        0;
        
      };
    
    };

    { -- DanceMoveKappaWhirl

      { -- HandRight
      
        -16+
        math.sin(math.pi*(a*2))*8;
      
        8+
        -math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*4
        +math.cos(math.pi*(a*2))*4;
        
      };
      
      { -- HandLeft
      
         16+
        math.sin(math.pi*(a*2))*8;
      
        8+
        -math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*4
        +math.cos(math.pi*(a*2))*4;
        
      };
      
      { -- Head
      
        math.sin(math.pi*(a*2))*6;
      
        6+
        -math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*4
        +math.cos(math.pi*(a*2))*6;
        
      };
      
      { -- Trunk
      
        math.tanh(math.pow(2,0)*math.sin(math.pi*(a*2)))*32;
      
        10+
        -math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*11
        +math.tanh(math.pow(2,1)*math.cos(math.pi*(a*2)))*5;
        
      };
      
      { -- FootRight
      
        -3+
         math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*4+
        math.tanh(math.pow(2,0)*math.cos(math.pi*(a*2+.75)))*4+
	math.tanh(math.pow(2,0)*math.sin(math.pi*(a*2)))*8;
        
        0;
        
      };
      
      { -- FootLeft
      
         3+
        -math.tanh(math.pow(2,1.5)*math.abs(math.sin(math.pi*(a*4))))*4+
        -math.tanh(math.pow(2,0)*math.cos(math.pi*(a*2+.75)))*4+
	math.tanh(math.pow(2,0)*math.sin(math.pi*(a*2)))*8;
        
        0;
        
      };
    
    };

  }
  
  for d=2,0,-1 do

    for i=max,0,-1 do
    
      local moveType=self.moveType
    
      local mxo,myo=math.floor(movement[moveType][i+1][1]),math.floor(movement[moveType][i+1][2])
      
      if idle then mxo,myo=0,0 end
      
      local flop
      
      --if 2<i and i<5 then
      --
      --  if flip==-1 then
      --  
      --    mxo=mxo*-1
      --  
      --  end
      --  
      --  flop=1
      --
      --else
      --
      --  assert(i~=3)
      
        if flip==1 then

          mxo=mxo*-1

        end
       
        flop=flip
      
      --end
      
      local yoinks=0
      
      --assert(spriteYoinksEnabled~=1)
      
      if i==2 and spriteYoinksEnabled==1 then
      
        yoinks=4
      
      end
    
      local quad=love.graphics.newQuad(360*(i+yoinks),0,360,360,360*(max+2),360)
    
      love.graphics.draw(_gfx[d+047],quad,mxo+xo+x-flop*180,myo+yo+y+height,0,flop,1)
    
    end
  
  end

end

Mover.render=Mover.renderNew

--    WHITE: ffffff
--     MINT: 6df7c1
--     BLUE: 11adc1
-- CHARCOAL: 606c81
--    BLACK: 393457
--     TEAL: 1e8875
--   FOREST: 5bb361
--     LIME: a1e55a
--   YELLOW: f7e476
--  ORGANGE: f99252
--   SALMON: cb4d68
-- BURGUNDY: 6a3771
--  MAGENTA: c92464
--     PINK: f48cb6
--      TAN: f7b69e
--      ASH: 9b9c82
