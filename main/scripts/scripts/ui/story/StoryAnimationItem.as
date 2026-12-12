package ui.story
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitGuide;
   import control.data.DataActionControl;
   import control.player.RolePlayerControl;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import render.role.Monster4Story;
   import render.role.Player;
   import render.role.Player4Story;
   import utils.FCopyObj;
   
   public class StoryAnimationItem extends Sprite implements ITween
   {
      
      private var m_itemXML:XML;
      
      private var m_playerData:PlayerData;
      
      private var m_playerImage:Player4Story;
      
      private var m_monsterData:MonsterData;
      
      private var m_monsterImage:Monster4Story;
      
      private var m_startX:int;
      
      private var m_startY:int;
      
      private var m_desX:int;
      
      private var m_desY:int;
      
      private var m_isMove:Boolean;
      
      private var m_type:int;
      
      private var m_timer:Timer;
      
      private var m_actArray:Array;
      
      private var m_lastArray:Array;
      
      private var m_dirArray:Array;
      
      private var m_actCount:int;
      
      private var m_scaleArr:Array;
      
      private var m_myStoryBuff:BuffLimitGuide;
      
      private var m_hasCheckPosition:Boolean = false;
      
      private var m_layer:Sprite;
      
      public function StoryAnimationItem(param1:XML)
      {
         super();
         if(param1)
         {
            this.m_itemXML = param1;
            init();
         }
      }
      
      public function setXML(param1:XML) : void
      {
         this.destroy();
         if(param1)
         {
            this.m_itemXML = param1;
            init();
         }
      }
      
      private function init() : void
      {
         var _loc1_:Player = null;
         this.destroy();
         m_layer = Global.g_SceneManager.getStoryLayer();
         m_actCount = 0;
         m_hasCheckPosition = false;
         m_actArray = String(this.m_itemXML.@actId).split(",");
         m_lastArray = String(this.m_itemXML.@lastTime).split(",");
         m_dirArray = String(this.m_itemXML.@dir).split(",");
         m_scaleArr = String(this.m_itemXML.@scale).split(",");
         if(int(m_actArray[0]) == 3 || int(m_actArray[0]) == 2)
         {
            m_isMove = true;
         }
         else
         {
            m_isMove = false;
         }
         m_type = int(this.m_itemXML.@type);
         if(m_type == 0)
         {
            if(String(this.m_itemXML.@soulId) == "myself")
            {
               m_playerData = FCopyObj.clone(GameData.me);
               m_playerData.h = 0;
               m_playerData.modelId = 2;
               _loc1_ = RolePlayerControl.getInstance().getPlayer(m_playerData.id) as Player;
               if(_loc1_)
               {
                  _loc1_.alpha = 0;
               }
               if(String(this.m_itemXML.@name) != "")
               {
                  m_playerData.name = String(this.m_itemXML.@name);
                  m_playerData.id = 0;
               }
               m_myStoryBuff = new BuffLimitGuide(GameData.me);
               BuffControl.getInstance().addClientBuff(m_myStoryBuff,GameData.g_id);
            }
            else
            {
               m_playerData = new PlayerData();
               m_playerData.h = 0;
               m_playerData.name = this.m_itemXML.@name;
               m_playerData.soulID = int(this.m_itemXML.@soulId);
               m_playerData.modelId = 2;
               m_playerData.classID = m_playerData.soulID;
               m_playerData.HP = 99999;
               m_playerData.maxHP = 99999;
               m_playerData.maxMP = 100;
               m_playerData.MP = 100;
            }
            m_playerData.speed = 1000;
            m_playerData.panelDir = int(m_dirArray[0]);
            m_playerData.actID = int(m_actArray[0]);
            m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_playerImage.reset(m_playerData);
            if(Number(m_scaleArr[0]) > 0)
            {
               m_playerImage.scaleX = Number(m_scaleArr[0]);
               m_playerImage.scaleY = Number(m_scaleArr[0]);
            }
            if(int(m_lastArray[0]) == 0 && int(m_actArray[0]) != 1)
            {
               m_playerImage.changeActId = false;
            }
            m_playerImage.stopRenderShadowAndName(false);
            if(m_playerData.id != GameData.g_id)
            {
               m_playerImage.myNameState = -1;
            }
            m_playerImage.makeClassID();
            RenderControl.getInstance().addItem(m_playerImage);
            staticCFG.pushSpriteList(m_playerImage);
            m_layer.addChild(m_playerImage);
            if(m_isMove)
            {
               TweenControl.getInstance().addTween(this);
            }
         }
         else
         {
            m_monsterData = new MonsterData();
            m_monsterData.h = 0;
            m_monsterData.panelDir = int(m_dirArray[0]);
            m_monsterData.name = this.m_itemXML.@name;
            m_monsterData.actID = int(m_actArray[0]);
            m_monsterData.soulID = int(this.m_itemXML.@soulId);
            m_monsterData.classID = m_monsterData.soulID;
            m_monsterData.HP = 99999;
            m_monsterData.maxHP = 99999;
            m_monsterImage = new Monster4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_monsterImage.reset(m_monsterData);
            if(Number(m_scaleArr[0]) > 0)
            {
               m_monsterImage.scaleX = Number(m_scaleArr[0]);
               m_monsterImage.scaleY = Number(m_scaleArr[0]);
            }
            RenderControl.getInstance().addItem(m_monsterImage);
            staticCFG.pushSpriteList(m_monsterImage);
            m_layer.addChild(m_monsterImage);
            if(m_isMove)
            {
               TweenControl.getInstance().addTween(this);
            }
         }
         this.resetPosition();
         if(!m_isMove && int(m_lastArray[0]) != 0)
         {
            this.m_timer = new Timer(int(m_lastArray[0]),1);
            m_timer.addEventListener("timerComplete",onTimerComplete);
            m_timer.start();
         }
      }
      
      public function onTimerComplete(param1:TimerEvent) : void
      {
         m_timer.stop();
         m_timer.removeEventListener("timerComplete",onTimerComplete);
         m_timer = null;
         var _loc2_:int = int(this.m_actArray[this.m_actCount + 1]);
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         m_actCount = m_actCount + 1;
         if(m_type == 0)
         {
            m_playerData.actID = _loc2_;
            if(int(m_dirArray[m_actCount]) != 0)
            {
               m_playerData.panelDir = int(m_dirArray[m_actCount]);
            }
            m_playerImage.reset(m_playerData);
            if(_loc2_ == 3 || _loc2_ == 2)
            {
               this.m_isMove = true;
               TweenControl.getInstance().addTween(this);
            }
            else if(int(m_lastArray[m_actCount]) != 0)
            {
               this.m_timer = new Timer(int(m_lastArray[m_actCount]),1);
               m_timer.addEventListener("timerComplete",onTimerComplete);
               m_timer.start();
            }
         }
         else
         {
            m_monsterData.actID = _loc2_;
            if(int(m_dirArray[m_actCount]) != 0)
            {
               m_monsterData.panelDir = int(m_dirArray[m_actCount]);
            }
            m_monsterImage.reset(m_monsterData);
            if(_loc2_ == 3 || _loc2_ == 2)
            {
               this.m_isMove = true;
               TweenControl.getInstance().addTween(this);
            }
            else if(int(m_lastArray[m_actCount]) != 0)
            {
               this.m_timer = new Timer(int(m_lastArray[m_actCount]),1);
               m_timer.addEventListener("timerComplete",onTimerComplete);
               m_timer.start();
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function resetPosition() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = null;
         var _loc2_:String = this.m_itemXML.@startPos;
         var _loc3_:String = this.m_itemXML.@desPos;
         if(_loc2_ != "")
         {
            if(_loc2_ == "myself")
            {
               m_startX = GameData.me.x;
               m_startY = GameData.me.y;
            }
            else
            {
               _loc4_ = _loc2_.split(",");
               m_startX = int(_loc4_[0]) - m_layer.x;
               m_startY = int(_loc4_[1]) - m_layer.y;
            }
         }
         if(_loc3_ != "")
         {
            _loc1_ = _loc3_.split(",");
            m_desX = int(_loc1_[0]) - m_layer.x;
            m_desY = int(_loc1_[1]) - m_layer.y;
         }
         else
         {
            m_desX = m_startX;
            m_desY = m_startY;
         }
         if(m_type == 0)
         {
            m_playerData.x = m_startX;
            m_playerData.y = m_startY;
            m_playerImage.reset(m_playerData);
         }
         else
         {
            m_monsterData.x = m_startX;
            m_monsterData.y = m_startY;
            m_monsterImage.reset(m_monsterData);
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1 > 0 && !m_hasCheckPosition)
         {
            m_hasCheckPosition = true;
            resetPosition();
         }
         if(m_type == 0)
         {
            if(m_playerData.x != m_desX)
            {
               _loc3_ = staticCFG.currentMoveXSpeed * param1 * m_playerData.speed * 0.001;
               _loc2_ = this.m_desX - m_playerData.x;
               if(Math.abs(_loc2_) <= _loc3_)
               {
                  m_playerData.x = m_desX;
               }
               else if(_loc2_ > 0)
               {
                  m_playerData.x += _loc3_;
               }
               else
               {
                  m_playerData.x -= _loc3_;
               }
            }
            else
            {
               m_playerData.actID = 1;
               m_playerImage.reset(m_playerData);
               TweenControl.getInstance().removeTween(this);
               this.m_isMove = false;
            }
         }
         else if(m_monsterData.x != m_desX)
         {
            _loc3_ = staticCFG.currentMoveXSpeed * param1 * 1000 * 0.001;
            _loc2_ = this.m_desX - m_monsterData.x;
            if(Math.abs(_loc2_) <= _loc3_)
            {
               m_monsterData.x = m_desX;
            }
            else if(_loc2_ > 0)
            {
               m_monsterData.x += _loc3_;
            }
            else
            {
               m_monsterData.x -= _loc3_;
            }
         }
         else
         {
            m_monsterData.actID = 1;
            m_monsterImage.reset(m_monsterData);
            TweenControl.getInstance().removeTween(this);
            this.m_isMove = false;
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:Player = null;
         if(m_playerImage)
         {
            TweenControl.getInstance().removeTween(this);
            RenderControl.getInstance().removeItem(m_playerImage);
            staticCFG.popSpriteList(m_playerImage);
            m_playerImage.destroy();
            m_playerImage = null;
            if(m_playerData.id == GameData.g_id)
            {
               _loc1_ = RolePlayerControl.getInstance().getPlayer(m_playerData.id) as Player;
               if(_loc1_)
               {
                  _loc1_.alpha = 1;
               }
            }
            m_playerData = null;
         }
         if(m_monsterImage)
         {
            TweenControl.getInstance().removeTween(this);
            staticCFG.popSpriteList(m_monsterImage);
            RenderControl.getInstance().removeItem(m_monsterImage);
            m_monsterImage.destroy();
            m_monsterImage = null;
            m_monsterData = null;
         }
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timerComplete",onTimerComplete);
            m_timer = null;
         }
         m_actArray = null;
         m_lastArray = null;
         if(this.m_myStoryBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,this.m_myStoryBuff.id);
            m_myStoryBuff.destroy();
         }
      }
   }
}

