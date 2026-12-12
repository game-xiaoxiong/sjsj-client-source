package func.fishGame.ui
{
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.RenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import func.fishGame.FishGameControl;
   import func.fishGame.data.FishConfigData;
   import func.fishGame.data.FishConfigDataItem;
   import render.role.Player;
   
   public class FishItem extends Player
   {
      
      public static const SWIMTYPE:int = 1;
      
      public static const CATCHEDTYPE:int = 2;
      
      public static const DEADTYPE:int = 3;
      
      private var m_confIndex:int;
      
      private var m_confDataItem:FishConfigDataItem;
      
      private var m_ox:Number;
      
      private var m_oy:Number;
      
      private var m_renderType:int = 1;
      
      private var m_offsetY:int;
      
      public function FishItem(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.select = false;
         m_stopRenderShadowAndName = true;
         m_data = new PlayerData();
      }
      
      public function get confIndex() : int
      {
         return m_confIndex;
      }
      
      public function set renderType(param1:int) : void
      {
         m_renderType = param1;
      }
      
      public function set oy(param1:Number) : void
      {
         m_oy = param1;
      }
      
      public function set ox(param1:Number) : void
      {
         m_ox = param1;
      }
      
      public function set confIndex(param1:int) : void
      {
         m_confIndex = param1;
         m_confDataItem = FishConfigData.getInstance().getItem(m_confIndex);
      }
      
      override protected function bodyReset(param1:ActionData) : void
      {
         m_body.reset(param1,true);
      }
      
      public function showOrHide(param1:Boolean, param2:DisplayObjectContainer) : void
      {
         if(param1)
         {
            param2.addChild(this);
            RenderControl.getInstance().addItem(this);
         }
         else
         {
            if(param2.contains(this))
            {
               param2.removeChild(this);
            }
            RenderControl.getInstance().removeItem(this);
         }
         this.visible = param1;
      }
      
      override protected function isShowPlayerAll() : Boolean
      {
         return staticCFG.gShowPlayerAll;
      }
      
      override protected function renderNormal(param1:int) : void
      {
         if(FishGameControl.getInstance().funcData.gameStatus == 3)
         {
            return;
         }
         switch(m_renderType - 1)
         {
            case 0:
               m_data.actID = 3;
               m_data.x += m_confDataItem.swimSpeed * param1 / 1000 * m_data.panelDir;
               if(m_data.x > 1080 || m_data.x < -80)
               {
                  if(m_confDataItem.notRepeat)
                  {
                     FishGameControl.getInstance().killFish(this);
                  }
                  else
                  {
                     if(m_ox > 0 && m_ox < 1000)
                     {
                        m_ox = FishGameControl.getInstance().getRandom(200,1000);
                     }
                     m_data.x = m_ox;
                     m_data.y = FishGameControl.getInstance().getRandom(380,550);
                  }
               }
               break;
            case 1:
               m_data.actID = 1;
               m_data.x = FishGameControl.getInstance().getYugouX();
               m_data.y = FishGameControl.getInstance().getYugouY() + this.height / 2 - this.actionYoffset;
         }
         super.renderNormal(param1);
      }
   }
}

