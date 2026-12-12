package render.role
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.PetData;
   import data.PlayerData;
   import flash.events.Event;
   import utils.ColorTool;
   
   public class VipPet extends Player
   {
      
      private var m_ghostMode:Boolean;
      
      private var m_openEyeCount:int;
      
      private var m_closeEyeCount:int;
      
      public function VipPet(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         select = false;
         m_body.addEventListener("complete",onActionComplete);
      }
      
      override protected function bodyReset(param1:ActionData) : void
      {
         m_body.reset(param1,true);
      }
      
      public function showOrHide(param1:Boolean) : void
      {
         if(!param1)
         {
            this.m_renderManager.removeItem(this);
            Global.g_SceneManager.removeChildFromScene(this,3);
            staticCFG.popSpriteList(this);
         }
         else
         {
            this.m_renderManager.addItem(this);
            Global.g_SceneManager.addChildToScene(this,3);
            staticCFG.pushSpriteList(this);
         }
         this.visible = param1;
      }
      
      override public function clear() : void
      {
         if(!m_data)
         {
            return;
         }
         (m_data as PetData).master = null;
         super.clear();
      }
      
      override protected function renderShadow(param1:int, param2:Boolean = true) : void
      {
      }
      
      override protected function renderNormal(param1:int) : void
      {
         super.renderNormal(param1);
         var _loc2_:PlayerData = (m_data as PetData).master as PlayerData;
         if(_loc2_ && _loc2_.modelId == 4)
         {
            if(!m_ghostMode)
            {
               m_ghostMode = true;
               this.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         else if(m_ghostMode)
         {
            m_ghostMode = false;
            this.filters = null;
         }
      }
      
      override protected function onBodyChange(param1:Event) : void
      {
      }
      
      private function onActionComplete(param1:Event) : void
      {
         if(this.m_data.actID == 1 || this.m_data.actID == 4)
         {
            if(m_openEyeCount < 10 && (Math.random() > 0.15 || m_closeEyeCount > 2))
            {
               trace("宠物动作变成不眨眼");
               m_bodyChangeReturnID = 1;
               m_openEyeCount = m_openEyeCount + 1;
               m_closeEyeCount = 0;
            }
            else
            {
               trace("宠物动作变成眨眼");
               m_bodyChangeReturnID = 4;
               m_openEyeCount = 0;
               m_closeEyeCount = m_closeEyeCount + 1;
            }
         }
         else if(this.m_data.actID == 2 || this.m_data.actID == 3)
         {
            if(m_openEyeCount < 10 && (Math.random() > 0.15 || m_closeEyeCount > 2))
            {
               trace("宠物动作变成不眨眼走路");
               m_bodyChangeReturnID = 3;
               m_openEyeCount = m_openEyeCount + 1;
               m_closeEyeCount = 0;
            }
            else
            {
               trace("宠物动作变成眨眼走路");
               m_bodyChangeReturnID = 2;
               m_openEyeCount = 0;
               m_closeEyeCount = m_closeEyeCount + 1;
            }
         }
      }
      
      override protected function isShowPlayerAll() : Boolean
      {
         return staticCFG.gShowPlayerAll;
      }
   }
}

