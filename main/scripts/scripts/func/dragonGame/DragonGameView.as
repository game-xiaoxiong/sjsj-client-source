package func.dragonGame
{
   import animation.ITween;
   import cfg.Global;
   import control.KeyControl;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.mission.MissionModule;
   import func.rewardBubble.RewardBubbleControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class DragonGameView extends F_window implements ITween
   {
      
      private var m_bIsA:Boolean;
      
      private var m_bIsD:Boolean;
      
      private var m_nSocre:int;
      
      private var m_iTotalTime:int;
      
      private var m_funCallBack:Function;
      
      private var m_arrItemsPool:Vector.<DragonGameItem>;
      
      private var m_arrItems:Vector.<DragonGameItem>;
      
      private var m_mcDragon:DragonObj;
      
      private var m_mcEnd:MovieClip;
      
      private var m_btnSkin:F_button;
      
      private var m_iShowItemTime:int;
      
      public function DragonGameView()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["DragonGame"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("DragonGame_MainView_Mc") as MovieClip;
         m_mcDragon = new DragonObj(m_mainView["fla_mcDragon"]);
         m_mcEnd = m_mainView["fla_mcEnd"] as MovieClip;
         m_btnSkin = new F_button(m_mainView["fla_btnSkil"]);
         m_mcEnd.addFrameScript(m_mcEnd.totalFrames - 2,onPlayEndMovie);
         super.createChildren();
         initEvent();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         initEvent();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         resetPostion(344,344);
         if(m_funCallBack != null)
         {
            m_funCallBack(m_nSocre);
         }
         DragonGameItemInfo.m_iScore = m_nSocre;
      }
      
      private function initDrag() : void
      {
         if(m_mcDragon != null)
         {
            m_mcDragon.showType();
         }
         resetPostion(344,344);
      }
      
      private function resetPostion(param1:Number, param2:Number) : void
      {
         if(m_mcDragon != null)
         {
            m_mcDragon.setPosition(param1,param2);
         }
      }
      
      private function initEvent() : void
      {
         this.m_mcEnd.gotoAndStop(1);
         initDrag();
         KeyControl.addKeyDownListener(onKeyDown);
         KeyControl.addKeyUpListener(onKeyUp);
         m_bIsA = false;
         m_bIsD = false;
         TweenControl.getInstance().addTween(this);
         m_iTotalTime = 0;
         m_nSocre = 0;
         m_arrItemsPool = new Vector.<DragonGameItem>();
         m_arrItems = new Vector.<DragonGameItem>();
         m_btnSkin.addEventListener("click",onSKin);
         MissionModule.getInstance().taskListVisible = false;
      }
      
      private function removeEvent() : void
      {
         var _loc1_:DragonGameItem = null;
         m_btnSkin.removeEventListener("click",onSKin);
         KeyControl.removeKeyDownListener(onKeyDown);
         KeyControl.removeKeyUpListener(onKeyUp);
         TweenControl.getInstance().removeTween(this);
         for each(_loc1_ in m_arrItemsPool)
         {
            _loc1_.dispose();
         }
         for each(_loc1_ in m_arrItems)
         {
            _loc1_.dispose();
         }
         MissionModule.getInstance().taskListVisible = true;
      }
      
      private function onKeyDown(param1:int) : void
      {
         switch(param1)
         {
            case 65:
            case 37:
               m_bIsA = true;
               break;
            case 68:
            case 39:
               m_bIsD = true;
         }
      }
      
      private function onKeyUp(param1:int) : void
      {
         switch(param1)
         {
            case 65:
            case 37:
               m_bIsA = false;
               break;
            case 68:
            case 39:
               m_bIsD = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_mcDragon == null)
         {
            return;
         }
         var _loc2_:int = 1;
         var _loc3_:Number = m_mcDragon.getObjX();
         if(m_bIsA && !m_bIsD)
         {
            m_mcDragon.updateObjDir(-1);
            _loc2_ = 2;
            _loc3_ -= 14;
            if(_loc3_ <= 0)
            {
               _loc3_ = 0;
            }
         }
         if(m_bIsD && !m_bIsA)
         {
            m_mcDragon.updateObjDir(1);
            _loc2_ = 2;
            _loc3_ += 14;
            if(_loc3_ >= this.width - 270)
            {
               _loc3_ = this.width - 270;
            }
         }
         m_mcDragon.setObjX(_loc3_);
         m_mcDragon.dragonState(_loc2_);
         updateTime(param1);
         addGameItem(param1);
         updateItem(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function updateTime(param1:int) : void
      {
         m_iTotalTime += param1;
         var _loc2_:int = 60000 - m_iTotalTime;
         if(_loc2_ < 0)
         {
            TweenControl.getInstance().removeTween(this);
            _loc2_ = 0;
         }
         if(m_mainView != null)
         {
            m_mainView["fla_txtTime"].text = "00:" + int(_loc2_ / 1000);
            m_mainView["fla_txtScore"].text = "" + m_nSocre;
         }
         if(_loc2_ == 0)
         {
            this.onOverGame();
         }
      }
      
      public function setCallBack(param1:Function) : void
      {
         m_funCallBack = param1;
      }
      
      private function updateItem(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = int(m_arrItems.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = m_arrItems[_loc3_].updateItemPosition(m_mcDragon,m_iTotalTime);
            hitType(_loc4_,m_arrItems[_loc3_].x,m_arrItems[_loc3_].y);
            if(!m_arrItems[_loc3_].isShow())
            {
               m_arrItemsPool.push(m_arrItems[_loc3_]);
               m_arrItems[_loc3_] = m_arrItems[m_arrItems.length - 1];
               _loc2_--;
               m_arrItems.length = _loc2_;
               _loc3_--;
            }
            _loc3_++;
         }
      }
      
      private function addGameItem(param1:int) : void
      {
         var _loc2_:DragonGameItem = null;
         m_iShowItemTime += param1;
         if(m_iShowItemTime < 1000)
         {
            return;
         }
         m_iShowItemTime = 0;
         if(m_arrItemsPool.length > 0)
         {
            _loc2_ = m_arrItemsPool.shift();
         }
         else
         {
            _loc2_ = new DragonGameItem();
         }
         m_arrItems.push(_loc2_);
         _loc2_.updateItem(m_iTotalTime);
         if(m_mainView != null)
         {
            m_mainView.addChild(_loc2_);
         }
      }
      
      private function hitType(param1:int, param2:Number, param3:Number) : void
      {
         var _loc4_:Point = null;
         switch(param1)
         {
            case 0:
               break;
            case DragonGameItemInfo.DragonGame_BitMap_Meat:
               _loc4_ = new Point(this.x + param2,this.y + param3);
               m_nSocre += 20;
               RewardBubbleControl.getInstance().addNumber(20,_loc4_);
               break;
            case DragonGameItemInfo.DragonGame_BitMap_BlueGift:
               m_nSocre += 60;
               _loc4_ = new Point(this.x + param2,this.y + param3);
               RewardBubbleControl.getInstance().addNumber(60,_loc4_);
               break;
            case DragonGameItemInfo.DragonGame_BitMap_Bombon:
               m_mcDragon.dragonState(3);
         }
      }
      
      private function onPlayEndMovie() : void
      {
         removeItem();
         this.m_mcEnd.stop();
         this.hide();
      }
      
      private function onOverGame() : void
      {
         removeEvent();
         this.m_mcEnd.gotoAndPlay(1);
      }
      
      private function removeItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(m_arrItems.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            m_arrItems[_loc2_].dispose();
            if(!m_arrItems[_loc2_].isShow())
            {
               if(m_arrItems[_loc2_].parent)
               {
                  m_mainView.removeChild(m_arrItems[_loc2_]);
               }
               m_arrItemsPool.push(m_arrItems[_loc2_]);
               m_arrItems[_loc2_] = m_arrItems[m_arrItems.length - 1];
               _loc1_--;
               m_arrItems.length = _loc1_;
               _loc2_--;
            }
            _loc2_++;
         }
      }
      
      private function onSKin(param1:MouseEvent) : void
      {
         removeEvent();
         onPlayEndMovie();
      }
   }
}

