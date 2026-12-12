package render.role
{
   import control.IRenderControl;
   import control.ObjectManager;
   import control.effect.ActDeclayContol;
   import control.events.DataRoleEvent;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.PetData;
   import data.PlayerData;
   import data.equip.SuitDataControl;
   import flash.display.DisplayObjectContainer;
   
   public class Player4Story extends Player
   {
      
      private var m_showName:Boolean = true;
      
      private var m_changeActId:Boolean = true;
      
      private var m_isShowRidePet:Boolean = false;
      
      private var m_haloResId:int;
      
      private var m_waterResId:int;
      
      private var m_ridePet:RidePet;
      
      private var m_ridePetData:PetData;
      
      public function Player4Story(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         select = false;
      }
      
      public function get ridePet() : RidePet
      {
         return m_ridePet;
      }
      
      public function get isShowRidePet() : Boolean
      {
         return m_isShowRidePet;
      }
      
      public function set isShowRidePet(param1:Boolean) : void
      {
         m_isShowRidePet = param1;
      }
      
      public function showStoryRidePet(param1:int, param2:DisplayObjectContainer) : void
      {
         if(m_isShowRidePet)
         {
            if(!m_ridePet)
            {
               m_ridePet = ObjectManager.getInstance().getRidePet();
               m_ridePetData = new PetData();
               m_ridePetData.soulID = param1;
               m_ridePetData.resetPetData(m_data);
               m_ridePetData.titleName = "";
               m_ridePet.reset(m_ridePetData);
               if(param2)
               {
                  m_ridePet.showOrHide(true,param2);
               }
            }
            else
            {
               m_ridePetData.soulID = param1;
               m_data.isRideWater = true;
               m_ridePetData.resetPetData(m_data);
               m_ridePetData.titleName = "";
               m_ridePet.reset(m_ridePetData);
            }
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function reset(param1:PlayerData) : void
      {
         if(m_data != param1)
         {
            if(m_data)
            {
               m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            }
            m_data = param1;
            if(m_changeActId)
            {
               m_data.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            }
         }
         if(param1)
         {
            param1.updateSuitId();
         }
         super.removeExtraArrow();
         this.resetData();
      }
      
      override public function refresh(param1:int) : void
      {
         renderNormal(param1);
      }
      
      protected function resetData() : void
      {
         var _loc2_:ActionData = null;
         var _loc1_:ActionData = null;
         this.m_data.titleOptionChanged = true;
         m_data.suitBodyId = m_data.suitSoulId;
         if(m_data.classID == 10045)
         {
            _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_body",m_data.classID,m_data.suitBodyId,m_data.actID);
         }
         else if(this.m_data.skinItem > 0)
         {
            _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_body",m_data.classID,m_data.suitBodyId,m_data.actID);
         }
         else
         {
            _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_body",m_data.classID,m_data.suitSoulId,m_data.actID);
         }
         m_weaponSuitId = m_data.suitSoulId;
         if(_loc2_)
         {
            m_nameHeight = _loc2_.m_nameH;
         }
         m_body.reset(_loc2_,true);
         resetWeapon(_loc2_);
         resetWeaponEff(_loc2_);
         m_cellGroup.reset();
         if(this.m_data.IAmGP)
         {
            if(!_loc1_)
            {
               _loc1_ = SuitDataControl.getInstance().getNameFrameData(1);
            }
            _loc1_.m_y = m_nameHeight + 15;
            m_nameFrame.reset(_loc1_);
         }
         else
         {
            m_nameFrame.clear();
         }
         if(_loc2_ && _loc2_.m_delayEffect > 0)
         {
            ActDeclayContol.getInstance().addMonsterEff(m_data.id,m_data.actID,_loc2_.m_delayEffect);
         }
         m_effect.reset(m_actionDataHolder.getActionData("ACT_effect",m_data.classID,m_data.actID));
         m_lastPlayerActId = m_data.actID;
         refresh(0);
      }
      
      override protected function renderNormal(param1:int) : void
      {
         renderDirection();
         updateXYH();
         m_shape.graphics.clear();
         this.renderShadow(param1);
         this.renderBuffDown(param1,true);
         m_body.render(param1,1);
         m_weapon.render(param1,1);
         m_weaponEff.render(param1,1);
         if(m_showName)
         {
            this.renderName();
         }
         m_effect.render(param1,1);
         m_nameFrame.render(param1,1);
         if(m_bodyChangeReturnID != -1)
         {
            m_data.actID = m_bodyChangeReturnID;
            m_bodyChangeReturnID = -1;
         }
      }
      
      override public function get complete() : Boolean
      {
         return false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function makeClassID() : void
      {
         super.makeClassID();
         resetData();
      }
      
      public function set myNameState(param1:int) : void
      {
         this.nameState = param1;
         this.m_data.titleOptionChanged = true;
      }
      
      public function set showName(param1:Boolean) : void
      {
         this.m_showName = param1;
      }
      
      public function set changeActId(param1:Boolean) : void
      {
         this.m_changeActId = param1;
         if(m_changeActId)
         {
            if(this.m_data)
            {
               m_data.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            }
         }
         else if(this.m_data)
         {
            m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         }
      }
      
      override public function resetWhenRidePetChange(param1:RidePet = null) : void
      {
         super.resetWhenRidePetChange(m_ridePet);
      }
      
      public function showSoulHalo(param1:int) : void
      {
         if(m_haloResId != param1)
         {
            this.hideSoulHalo();
            m_haloResId = param1;
            this.addEffect(param1,param1,2);
         }
      }
      
      public function hideSoulHalo() : void
      {
         if(m_haloResId != 0)
         {
            this.removeEffect(m_haloResId);
            m_haloResId = 0;
         }
      }
      
      public function showSoulWater(param1:int, param2:int) : void
      {
         if(this.m_data.waterProof != param1)
         {
            this.m_data.waterProof = param1;
            this.m_data.waterResId = param2;
         }
      }
      
      public function hideSoulWater() : void
      {
         if(this.m_data.waterProof != 0)
         {
            this.m_data.waterProof = 0;
            this.m_data.waterResId = 0;
         }
      }
   }
}

