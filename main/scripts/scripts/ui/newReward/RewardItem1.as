package ui.newReward
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class RewardItem1 extends Sprite
   {
      
      private static const STATE_APPEARING:int = 1;
      
      private static const STATE_BACK:int = 2;
      
      private static const STATE_FLIP:int = 3;
      
      private static const STATE_FRONT:int = 4;
      
      private static const STATE_BACK_SELECT:int = 5;
      
      private static const STATE_FRONT_SELECTED:int = 6;
      
      private static const STATE_SHUFFLING:int = 7;
      
      public static const FLIP_OVER:String = "FLIP_OVER";
      
      public static const APPEAR_OVER:String = "APPEAR_OVER";
      
      public static const SHUFFLE_OVER:String = "SHUFFLE_OVER";
      
      private var m_content:MovieClip;
      
      private var m_mcCardAppear:MovieClip;
      
      private var m_mcCardSelect:MovieClip;
      
      private var m_mcFrontSide1:RewardItemFrontSide;
      
      private var m_mcCardUnselect:MovieClip;
      
      private var m_mcFrontSide2:RewardItemFrontSide;
      
      private var m_mcCardShuffle:MovieClip;
      
      private var m_bitmapHint:ResetBitmap;
      
      private var m_state:int;
      
      private var m_showSelected:int;
      
      private var m_index:int;
      
      private var m_playerName:String;
      
      public function RewardItem1(param1:int)
      {
         super();
         initName();
         this.m_index = param1;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_PassReward_RewordItem1") as MovieClip;
         m_mcCardAppear = m_content["fla_mcCardAppear"] as MovieClip;
         m_mcCardAppear.mouseEnabled = false;
         m_mcCardAppear.mouseChildren = false;
         m_mcCardSelect = m_content["fla_mcCardSelect"] as MovieClip;
         m_mcFrontSide1 = new RewardItemFrontSide(m_content["fla_mcCardSelect"]["fla_mcFrontSide"] as MovieClip);
         m_mcCardUnselect = m_content["fla_mcCardUnselect"] as MovieClip;
         m_mcFrontSide2 = new RewardItemFrontSide(m_content["fla_mcCardUnselect"]["fla_mcFrontSide"] as MovieClip);
         m_mcCardShuffle = m_content["fla_mcCardShuffle"] as MovieClip;
         this.addChild(this.m_content);
         m_mcCardAppear.addFrameScript(m_mcCardAppear.totalFrames - 1,onStop);
         m_mcCardSelect.addFrameScript(m_mcCardSelect.totalFrames - 1,onStop);
         m_mcCardUnselect.addFrameScript(m_mcCardUnselect.totalFrames - 1,onStop);
         m_mcCardShuffle.addFrameScript(m_mcCardShuffle.totalFrames - 1,onStop);
         this.addEventListener("mouseOver",onMouseOver);
         this.addEventListener("mouseOut",onMouseOut);
         this.addEventListener("click",onMouseClick);
         m_bitmapHint = new ResetBitmap();
         m_bitmapHint.x = -2;
         m_bitmapHint.y = 156;
         m_content.addChild(m_bitmapHint);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(this.m_state == 2 || this.m_state == 5)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_CLICK_ITEM",[this.m_index]));
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this.m_state == 2)
         {
            this.showBackSideSelected();
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(this.m_showSelected)
         {
            return;
         }
         if(this.m_state == 5)
         {
            this.showBackSide();
         }
      }
      
      private function onStop() : void
      {
         switch(this.m_state - 1)
         {
            case 0:
               this.m_state = 2;
               this.dispatchEvent(new Event("APPEAR_OVER"));
               this.showBackSide();
               break;
            case 2:
               this.m_state = 4;
               this.dispatchEvent(new Event("FLIP_OVER"));
               if(RewardControl.getInstance().showSelfFrame && this.m_playerName == GameData.me.name)
               {
                  this.showFrontSideSelected();
               }
               else
               {
                  this.showFrontSide();
               }
               break;
            case 6:
               this.m_state = 2;
               this.dispatchEvent(new Event("SHUFFLE_OVER"));
               this.showBackSide();
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_FLIP_ITEM"));
      }
      
      private function hideAll() : void
      {
         this.m_mcCardAppear.gotoAndStop(1);
         m_mcCardAppear.visible = false;
         this.m_mcCardSelect.gotoAndStop(1);
         m_mcCardSelect.visible = false;
         this.m_mcCardUnselect.gotoAndStop(1);
         m_mcCardUnselect.visible = false;
         m_mcCardShuffle.gotoAndStop(1);
         m_mcCardShuffle.visible = false;
      }
      
      public function flip() : void
      {
         this.m_state = 3;
         this.hideAll();
         this.buttonMode = false;
         this.mouseChildren = false;
         if(RewardControl.getInstance().showSelfFrame && m_playerName == GameData.me.name)
         {
            this.m_mcCardSelect.gotoAndPlay(1);
            this.m_mcCardSelect.visible = true;
         }
         else
         {
            this.m_mcCardUnselect.gotoAndPlay(1);
            this.m_mcCardUnselect.visible = true;
         }
      }
      
      public function showHint(param1:Boolean) : void
      {
         if(param1)
         {
            m_bitmapHint.getBitmapDataByStr("Adventure_DoubleReward_Hint");
         }
         else
         {
            m_bitmapHint.bitmapData = null;
         }
      }
      
      public function appear() : void
      {
         this.m_state = 1;
         this.hideAll();
         this.buttonMode = false;
         this.mouseChildren = false;
         this.m_mcCardAppear.gotoAndPlay(1);
         this.m_mcCardAppear.visible = true;
      }
      
      public function showFrontSide() : void
      {
         this.m_state = 4;
         this.hideAll();
         this.buttonMode = false;
         this.mouseChildren = true;
         this.m_mcCardUnselect.gotoAndStop(m_mcCardUnselect.totalFrames);
         this.m_mcCardUnselect.visible = true;
      }
      
      public function showBackSide() : void
      {
         this.m_state = 2;
         this.hideAll();
         this.buttonMode = true;
         this.mouseChildren = false;
         this.m_mcCardUnselect.visible = true;
      }
      
      public function showFrontSideSelected() : void
      {
         this.m_state = 6;
         this.hideAll();
         this.buttonMode = false;
         this.mouseChildren = true;
         this.m_mcCardSelect.gotoAndStop(m_mcCardUnselect.totalFrames);
         this.m_mcCardSelect.visible = true;
      }
      
      public function showBackSideSelected() : void
      {
         this.m_state = 5;
         this.hideAll();
         this.buttonMode = true;
         this.mouseChildren = false;
         this.m_mcCardSelect.gotoAndStop(1);
         this.m_mcCardSelect.visible = true;
      }
      
      public function shuffle() : void
      {
         this.m_state = 7;
         this.hideAll();
         this.buttonMode = false;
         this.mouseChildren = false;
         this.m_mcCardShuffle.gotoAndPlay(1);
         m_mcCardShuffle.visible = true;
      }
      
      public function setRewardItemData(param1:RewardItemData) : void
      {
         if(this.m_index != param1._index)
         {
            throw new Error("设置的物品位置与位置本身的ID不符合");
         }
         this.m_mcFrontSide1.setData(param1);
         this.m_mcFrontSide2.setData(param1);
         m_playerName = param1._playerName;
      }
      
      public function isFlip() : Boolean
      {
         return this.m_state == 4 || this.m_state == 6 || this.m_state == 3;
      }
      
      public function isShuffling() : Boolean
      {
         return this.m_state == 7;
      }
      
      public function destroy() : void
      {
         this.removeChild(this.m_content);
         this.m_content = null;
      }
   }
}

