package ui.vip
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.gp.GPGridData;
   import data.gp.GPLevelData;
   import flash.display.MovieClip;
   import uiComponent.tip.F_itemTip;
   
   public class GPRightGrid
   {
      
      private var m_tipItem:F_itemTip;
      
      private var m_content:MovieClip;
      
      private var m_mcGPRightIcon:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      public function GPRightGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_tipItem = new F_itemTip(m_content);
         initName();
         m_iconBitmap = new ResetBitmap();
         m_mcGPRightIcon.addChild(m_iconBitmap);
         this.m_content.hitArea = this.m_mcGPRightIcon;
         m_mcGPRightIcon.mouseEnabled = false;
      }
      
      private function initName() : void
      {
         m_mcGPRightIcon = this.m_content["fla_mcGPRightIcon"] as MovieClip;
      }
      
      public function setData(param1:GPGridData) : void
      {
         var _loc3_:GPLevelData = null;
         var _loc2_:GPGridData = null;
         this.m_tipItem.tipContent = param1.describe;
         if(param1.icon != null && param1.icon != "")
         {
            m_iconBitmap.getBitmapDataByStr(param1.icon);
         }
         if(GPControl.getInstance().myGPData.vipStatus == 1 && param1.level > 0 && param1.level == GPControl.getInstance().myGPData.vipLevel)
         {
            if(param1.type == 0)
            {
               if(!GPControl.getInstance().myGPData.hasGetWeekReward)
               {
                  this.m_tipItem.tipContent = param1.describe;
               }
               else
               {
                  this.m_tipItem.tipContent = param1.describe;
               }
            }
            else if(param1.type == 1)
            {
               if(!GPControl.getInstance().myGPData.hasGetDayReward)
               {
                  this.m_tipItem.tipContent = param1.describe;
               }
               else
               {
                  this.m_tipItem.tipContent = param1.describe;
               }
            }
         }
         if(param1.level == GPControl.getInstance().myGPData.vipLevel)
         {
            if(GPControl.getInstance().myGPData.vipLevel != GPControl.getInstance().preLevel && GPControl.getInstance().myGPData.vipLevel != 0 && GPControl.getInstance().myGPData.vipStatus == 1)
            {
               if(GPControl.getInstance().preLevel != 0)
               {
                  _loc3_ = GPControl.getInstance().getGPLevelData(GPControl.getInstance().preLevel);
                  _loc2_ = _loc3_.getGridData(param1.type);
                  if(!_loc2_ || _loc2_.describe == "")
                  {
                  }
               }
            }
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_tipItem.visible = param1;
      }
   }
}

