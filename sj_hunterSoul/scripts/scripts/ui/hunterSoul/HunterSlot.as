package ui.hunterSoul
{
   import cfg.Global;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.soul.SoulSlotData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import uiComponent.grid.F_absGridSoul;
   import utils.HashMap;
   
   public class HunterSlot extends F_absGridSoul
   {
      
      private var m_index:Point;
      
      private var m_mcChallenge:MovieClip;
      
      private var m_state:int;
      
      private var m_stateIcon:Bitmap;
      
      private var m_lockIcon:Bitmap;
      
      private var m_mcTime:MovieClip;
      
      public function HunterSlot(param1:MovieClip, param2:int = 1, param3:int = 0)
      {
         super(param1,param2,param3);
         if(param1.hasOwnProperty("fla_mcTime"))
         {
            this.m_mcTime = param1["fla_mcTime"];
            this.m_mcTime.visible = false;
         }
         if(param1.hasOwnProperty("fla_mcChallengeTime"))
         {
            this.m_mcChallenge = param1["fla_mcChallengeTime"];
            this.m_mcChallenge.visible = false;
         }
      }
      
      public function setIndex(param1:int, param2:int) : void
      {
         this.m_index = new Point(param1,param2);
      }
      
      public function getIndex() : Point
      {
         return this.m_index;
      }
      
      private function checkSoulIsLock(param1:int) : Boolean
      {
         var _loc2_:HashMap = HunterDataModel.getInstance().lockSoulArr;
         if(Boolean(_loc2_.getValue(param1)) && _loc2_.getValue(param1) == true)
         {
            return true;
         }
         return false;
      }
      
      override public function update(param1:SoulSlotData) : void
      {
         var _loc2_:String = null;
         super.update(param1);
         if(param1 is HunterData)
         {
            this.m_state = (param1 as HunterData).state;
            if(param1.itemId == 10401 && Boolean(this.m_mcChallenge))
            {
               this.m_mcChallenge.visible = true;
            }
            if(this.checkSoulIsLock(param1.itemId))
            {
               if(!this.m_lockIcon)
               {
                  this.m_lockIcon = new Bitmap();
                  this.m_lockIcon.x = 0;
                  this.m_lockIcon.y = 0;
                  m_avatarHolder.addChild(this.m_lockIcon);
               }
               m_avatarHolder.addChild(this.m_lockIcon);
               this.m_lockIcon.bitmapData = Global.g_ResourcesManager.getResForBitmap("HunterSoul_LockTrain");
            }
            else if(Boolean(this.m_lockIcon) && Boolean(this.m_lockIcon.parent))
            {
               m_avatarHolder.removeChild(this.m_lockIcon);
            }
            if(this.m_state == 0)
            {
               if(Boolean(this.m_stateIcon) && Boolean(this.m_stateIcon.parent))
               {
                  m_avatarHolder.removeChild(this.m_stateIcon);
               }
            }
            else
            {
               if(!this.m_stateIcon)
               {
                  this.m_stateIcon = new Bitmap();
                  m_avatarHolder.addChild(this.m_stateIcon);
               }
               m_avatarHolder.addChildAt(this.m_stateIcon,1);
               if(this.m_state == 1)
               {
                  _loc2_ = "SJ_HunterSoul_IconNew";
               }
               else
               {
                  _loc2_ = "SJ_HunterSoul_IconHot";
               }
               this.m_stateIcon.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
               if(m_gridSize > 1)
               {
                  this.m_stateIcon.x = 144 - this.m_stateIcon.width;
                  this.m_stateIcon.y = 144 - this.m_stateIcon.height;
               }
               else
               {
                  this.m_stateIcon.x = 72 - this.m_stateIcon.width;
                  this.m_stateIcon.y = 72 - this.m_stateIcon.height;
               }
            }
         }
      }
      
      public function updateTime(param1:int = 0) : void
      {
         if(this.m_mcTime)
         {
            if(param1 == 0)
            {
               this.m_mcTime.visible = false;
            }
            else
            {
               this.m_mcTime["fla_txtTime"].text = int(param1 / 60) + "分" + int(param1 % 60) + "秒";
               this.m_mcTime.visible = true;
            }
         }
      }
   }
}

