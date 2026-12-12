package render.role
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.ObjectManager;
   import control.data.DataMonsterControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.PetData;
   import data.RoleData;
   import data.map.MonsterInfo;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   
   public class RidePet extends Player
   {
      
      private var m_floatH:Number = 0;
      
      private var floatTick:int = 0;
      
      private var floatSpeed:Number = 6;
      
      private var m_lastMapId:int = -1;
      
      public function RidePet(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         select = false;
         m_body.addEventListener("complete",onActionComplete);
         visible = false;
         m_stopRenderShadowAndName = true;
      }
      
      public function get floatH() : Number
      {
         return m_floatH;
      }
      
      private function onActionComplete(param1:Event) : void
      {
         if(!(this.m_data.actID == 1 || this.m_data.actID == 4))
         {
            if(this.m_data.actID == 2 || this.m_data.actID == 3)
            {
            }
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
            (m_data as PetData).master.isRideWater = false;
            param2.removeChild(this);
            if(param2 == Global.g_SceneManager.getLayer(3))
            {
               staticCFG.popSpriteList(this);
            }
            ObjectManager.getInstance().recycleRidePet(this);
            this.m_lastMapId = -1;
         }
         else
         {
            this.m_renderManager.addItem(this);
            (m_data as PetData).master.isRideWater = true;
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
         countTheFloatH();
         m_body.offsetY = m_floatH;
      }
      
      private function countTheFloatH() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = ((m_data as PetData).sceneScrollSpeed - 0.2) / 0.8 * 4 + 4;
         if(_loc2_ > 8)
         {
            _loc2_ = 8;
         }
         floatTick += floatSpeed;
         if(floatTick > 360)
         {
            floatTick -= 360;
         }
         var _loc3_:Number = floatTick * 3.141592653589793 / 180;
         switch(int(m_data.soulID) - 1003)
         {
            case 0:
            case 1:
            case 2:
            case 3:
               _loc1_ = _loc2_;
               break;
            case 4:
               _loc1_ = 0;
               break;
            case 5:
            case 6:
            case 7:
            case 8:
               _loc1_ = _loc2_;
               break;
            default:
               _loc1_ = 0;
         }
         m_floatH = Math.sin(_loc3_) * _loc1_;
      }
      
      public function getMasterFilter(param1:int) : int
      {
         var _loc2_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param1);
         if(_loc2_)
         {
            return _loc2_.filterType;
         }
         return 0;
      }
      
      override protected function renderNormal(param1:int) : void
      {
         var _loc4_:PetData = m_data as PetData;
         var _loc3_:RoleData = _loc4_.master as RoleData;
         if(_loc3_ && _loc3_.buffContainer && _loc3_.buffContainer.hasHideBuff)
         {
            this.alpha = 0;
         }
         else
         {
            this.alpha = 1;
         }
         this.m_body.filterType = 0;
         if(_loc3_.id < 0)
         {
            this.m_body.filterType = this.getMasterFilter(_loc3_.classID);
         }
         var _loc2_:int = int(staticCFG.g_mapID);
         if(_loc2_ != m_lastMapId)
         {
            _loc4_.actID = 0;
            m_lastMapId = _loc2_;
         }
         _loc4_.resetPetData(_loc4_.master);
         updateXYH();
         renderDirection();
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
            if(m_bodyChangeReturnID == 1 && this.m_data.h != 0)
            {
               m_data.actID = 6;
            }
            else
            {
               m_data.actID = m_bodyChangeReturnID;
            }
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

