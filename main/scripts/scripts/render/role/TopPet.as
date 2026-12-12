package render.role
{
   import animation.motion.MotionObjectPool;
   import cfg.Global;
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.PetData;
   import data.PlayerData;
   import data.RoleData;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class TopPet extends Player
   {
      
      private var m_turnAroundCount:int = 0;
      
      private var m_turnRan:int = 0;
      
      private var m_currentTime:int;
      
      private var m_lastMapId:int = -1;
      
      private var m_ghostMode:Boolean;
      
      public function TopPet(param1:IBitmapDataHolder = null, param2:IActionDataHolder = null, param3:IRenderControl = null)
      {
         if(param1 == null)
         {
            param1 = Global.g_ResourcesManager;
         }
         if(param2 == null)
         {
            param2 = DataActionControl.getInstance();
         }
         if(param3 == null)
         {
            param3 = RenderControl.getInstance();
         }
         super(param1,param2,param3);
         select = false;
         m_body.addEventListener("complete",onActionComplete);
         visible = false;
         m_stopRenderShadowAndName = true;
      }
      
      override protected function onBodyChange(param1:Event) : void
      {
      }
      
      private function onActionComplete(param1:Event) : void
      {
         if(this.m_data.actID == 1 || this.m_data.actID == 4)
         {
            if(m_turnAroundCount == 0)
            {
               m_turnRan = CommonUtils.getRandomInRange(3,6);
            }
            if(m_turnAroundCount >= m_turnRan)
            {
               m_turnAroundCount = 0;
               m_bodyChangeReturnID = 3;
            }
            m_turnAroundCount = m_turnAroundCount + 1;
         }
         else if(this.m_data.actID == 2 || this.m_data.actID == 3)
         {
            m_bodyChangeReturnID = 1;
            m_turnAroundCount = 0;
         }
      }
      
      override protected function bodyReset(param1:ActionData) : void
      {
         m_body.reset(param1,true);
      }
      
      public function showOrHide(param1:Boolean, param2:DisplayObjectContainer = null) : void
      {
         if(visible == param1)
         {
            return;
         }
         if(param2 == null)
         {
            param2 = Global.g_SceneManager.getLayer(3);
         }
         if(!param1)
         {
            this.m_renderManager.removeItem(this);
            param2.removeChild(this);
            if(param2 == Global.g_SceneManager.getLayer(3))
            {
               staticCFG.popSpriteList(this);
            }
            MotionObjectPool.recycleObject(this);
            this.m_lastMapId = -1;
         }
         else
         {
            this.m_renderManager.addItem(this);
            param2.addChild(this);
            if(param2 == Global.g_SceneManager.getLayer(3))
            {
               staticCFG.pushSpriteList(this);
            }
         }
         this.visible = param1;
      }
      
      override public function clear() : void
      {
         super.clear();
      }
      
      override public function set h(param1:Number) : void
      {
         this.m_h = param1;
         this.m_shape.y = param1;
      }
      
      override protected function renderDirection() : void
      {
         if(this.m_data.panelDir != this.m_shape.scaleX)
         {
            this.m_shape.scaleX = m_data.panelDir;
            this.x -= m_data.panelDir * 180;
            m_isDrawNextFrame = true;
         }
      }
      
      override protected function renderNormal(param1:int) : void
      {
         var _loc5_:PetData = m_data as PetData;
         var _loc4_:RoleData = _loc5_.master as RoleData;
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
         if(_loc4_ && _loc4_.buffContainer && _loc4_.buffContainer.hasHideBuff)
         {
            this.alpha = 0;
         }
         else
         {
            this.alpha = 1;
         }
         var _loc3_:int = int(staticCFG.g_mapID);
         if(_loc3_ != m_lastMapId)
         {
            _loc5_.actID = 0;
            m_lastMapId = _loc3_;
         }
         _loc5_.resetPetData(_loc5_.master,"",2,param1);
         updateXYH();
         isEffectDraw();
         m_isShowPlayerAll = this.isShowPlayerAll();
         m_isShowPlayer = this.isShowPlayer() && m_isShowPlayerAll;
         m_isDraw = m_isShowPlayer && (m_isDrawNextFrame || Boolean(m_cellGroup.isDraw()) || Boolean(m_data.titleOptionChanged));
         m_isDrawNextFrame = false;
         if(!m_isShowPlayer || m_isDraw)
         {
            m_shape.graphics.clear();
            renderShadow(param1,m_isShowPlayerAll);
         }
         renderBuffDown(param1,m_isDraw);
         m_effect.drawUp(1,m_isDraw);
         m_body.drawUp(1,m_isDraw);
         m_body.drawDown(1,m_isDraw,1);
         m_body.render(param1,1,false);
         if(!m_isShowPlayer || m_isDraw)
         {
            renderFrontShadow(param1,m_isShowPlayerAll);
         }
         m_nameFrame.render(param1,1,m_isDraw);
         renderBuffUp(param1,m_isDraw);
         if(!m_isShowPlayer || m_isDraw)
         {
            renderName(m_isShowPlayerAll);
         }
         m_effect.drawDown(1,m_isDraw);
         renderTalk(param1);
         if(m_bodyChangeReturnID != -1)
         {
            m_data.actID = m_bodyChangeReturnID;
            m_bodyChangeReturnID = -1;
         }
         setPlayerData(param1);
         renderVibrate();
         m_effect.render(param1,1,false);
      }
      
      override protected function isShowPlayerAll() : Boolean
      {
         return staticCFG.gShowPlayerAll;
      }
   }
}

