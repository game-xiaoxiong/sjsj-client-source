package func.hell.hellMap.ui
{
   import cfg.Global;
   import data.Adventure.AdventureModel;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapConfigData;
   import func.hell.hellMap.data.HellMapConfigDataItem;
   import func.hell.hellMap.data.HellMapData;
   import func.kingdom.childFunc.SecretShopItem;
   import func.specialReward.SpecialRewardControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.myInterface.IChildFunction;
   import utils.ImageProcessUtil;
   
   public class HellMapPanel extends CommonWindow
   {
      
      private var m_mapPointVec:Vector.<HellMapPoint>;
      
      private var m_mapBgLayer:HellMapBg;
      
      private var m_mapPointLayer:MovieClip;
      
      private var m_funcData:HellMapData;
      
      private var m_hellMapFuncPanel:HellMapFuncPanel;
      
      private var m_mask:MovieClip;
      
      private var m_mcXuanwo:MovieClip;
      
      private var m_btnVec:Vector.<DisplayObject>;
      
      private var m_routeLayer:HellMapRouteLayer;
      
      private var m_mcFire:MovieClip;
      
      private var m_xuanwoFilter:ColorMatrixFilter;
      
      private var m_existPoint:Array = [];
      
      public function HellMapPanel(param1:MovieClip = null)
      {
         addOtherBtns();
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnVec = new Vector.<DisplayObject>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_btnVec.push(m_mainView["fla_btnCity" + _loc2_]);
            m_btnVec[_loc2_ - 1].addEventListener("click",onBtnCityClick);
            _loc2_++;
         }
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
         _loc1_.x = 814;
         _loc1_.y = 137;
         m_mainView.addChild(_loc1_);
         SpecialRewardControl.getInstance().pushMovieClip(_loc1_,30);
         m_mapPointVec = new Vector.<HellMapPoint>();
         m_mapPointLayer = m_mainView["fla_mcMapPointLayer"];
         m_funcData = HellMapControl.getInstance().funcData;
         m_mapBgLayer = new HellMapBg(m_mainView["fla_mcBgLayer"],this,0);
         m_hellMapFuncPanel = new HellMapFuncPanel(m_mainView["fla_mcFuncPanel"],this,0);
         m_mask = m_mainView["fla_mcMask"];
         m_mask.visible = false;
         initMapPoint();
         m_mcXuanwo = m_mainView["fla_mcXuanwo"];
         m_routeLayer = new HellMapRouteLayer(m_mainView["fla_mcLineLayer"],this,0);
         pushMovingObject(m_mcXuanwo);
         m_mcXuanwo.buttonMode = true;
         m_mcXuanwo.addEventListener("click",onXuanWoClick);
         m_mcFire = m_mainView["fla_mcFire"];
         pushMovingObject(m_mcFire);
         addOtherBtns();
      }
      
      private function onXuanWoClick(param1:MouseEvent) : void
      {
         this.hide();
         AdventureMapContorl.getInstance().openPanel();
      }
      
      private function onBtnCityClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(DisplayObject(param1.currentTarget));
         switch(_loc2_)
         {
            case 0:
            case 1:
               HellMapControl.getInstance().openHellMissionPanel();
               break;
            case 2:
               HellMapControl.getInstance().openTestPanel();
         }
      }
      
      private function addOtherBtns() : void
      {
         m_childFuncVec = new Vector.<IChildFunction>();
         var _loc1_:IChildFunction = new SecretShopItem();
         m_childFuncVec.push(_loc1_);
      }
      
      public function updateChildFunc(param1:Object) : void
      {
         for each(var _loc2_:IChildFunction in m_childFuncVec)
         {
            _loc2_.update(param1);
         }
      }
      
      private function onTestClick(param1:MouseEvent) : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         isExclusive = true;
         resourceName = "HellMap";
         if(m_resourceList)
         {
            m_resourceList = m_resourceList.concat(["Shipping_tips"]);
         }
         else
         {
            m_resourceList = ["Shipping_tips"];
         }
         mainViewClass = "HellMap_Mainview_Mc";
         exclusiveType = 1;
         layer = 7;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         initMapPoint();
         updateMapPoint();
         updateFuncPanel();
         if(m_funcData.testStatus >= 3)
         {
            turnToCamp(m_funcData.camp);
         }
         updateChildFunc(null);
         if(m_funcData.camp == 1)
         {
            if(m_xuanwoFilter == null)
            {
               m_xuanwoFilter = ImageProcessUtil.getInstance().generateToneColorMatrix(16711680,0.57);
            }
            m_mcXuanwo["fla_mc1"].filters = [m_xuanwoFilter];
         }
         else
         {
            m_mcXuanwo["fla_mc1"].filters = [];
         }
      }
      
      private function updateFuncPanel() : void
      {
         m_hellMapFuncPanel.update();
      }
      
      private function updateMapPoint() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         AdventureModel.getInstance().resetClearData();
         _loc1_ = 0;
         while(_loc1_ < m_mapPointVec.length)
         {
            m_mapPointVec[_loc1_].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_btnVec.length)
         {
            m_btnVec[_loc2_].visible = false;
            (m_btnVec[_loc2_] as Object).mouseEnabled = false;
            m_mcFire.visible = false;
            _loc2_++;
         }
         if(HellMapControl.getInstance().checkCanTest() != false)
         {
            if(m_funcData.testStatus < 3)
            {
               (m_btnVec[2] as Object).buttonMode = true;
               m_btnVec[2].visible = true;
               (m_btnVec[2] as Object).mouseEnabled = true;
            }
            else
            {
               m_btnVec[m_funcData.camp - 1].visible = true;
               (m_btnVec[m_funcData.camp - 1] as Object).mouseEnabled = true;
               m_mcFire.visible = true;
            }
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 3;
      }
      
      private function initNoCampMapPoint() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:HellMapConfigDataItem = null;
         var _loc1_:MovieClip = null;
         var _loc3_:HellMapPoint = null;
         var _loc2_:Array = HellMapConfigData.getInstance().getCampArr(0);
         var _loc6_:HellMapConfigDataItem = HellMapConfigData.getInstance().getCampArr(1)[1];
         var _loc7_:Array = _loc2_.concat(_loc6_);
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc8_ = _loc7_[_loc5_] as HellMapConfigDataItem;
            if(m_existPoint.indexOf(_loc8_.pointId) == -1)
            {
               _loc1_ = Global.g_ResourcesManager.getResForDisObj("HellMap_Point_Mc") as MovieClip;
               _loc3_ = new HellMapPoint(_loc1_,this,_loc8_.pointId);
               _loc3_.visible = false;
               m_mapPointLayer.addChild(_loc3_.content);
               m_mapPointVec.push(_loc3_);
               m_existPoint.push(_loc8_.pointId);
            }
            _loc5_++;
         }
      }
      
      public function initMapPoint() : void
      {
         var _loc4_:int = 0;
         var _loc6_:HellMapConfigDataItem = null;
         var _loc1_:MovieClip = null;
         var _loc2_:HellMapPoint = null;
         initNoCampMapPoint();
         var _loc3_:int = m_funcData.camp;
         var _loc5_:Array = HellMapConfigData.getInstance().getCampArr(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc4_] as HellMapConfigDataItem;
            if(_loc6_ != null)
            {
               if(m_existPoint.indexOf(_loc6_.pointId) == -1)
               {
                  _loc1_ = Global.g_ResourcesManager.getResForDisObj("HellMap_Point_Mc") as MovieClip;
                  _loc2_ = new HellMapPoint(_loc1_,this,_loc6_.pointId);
                  _loc2_.visible = false;
                  m_mapPointLayer.addChild(_loc2_.content);
                  m_mapPointVec.push(_loc2_);
                  m_existPoint.push(_loc6_.pointId);
               }
            }
            _loc4_++;
         }
      }
      
      private function turnToCamp(param1:int) : void
      {
         if(m_mapBgLayer)
         {
            m_mapBgLayer.changeBg(param1);
         }
      }
      
      public function resetMask(param1:Boolean) : void
      {
         if(m_mask)
         {
            this.m_mask.visible = param1;
         }
      }
      
      public function updateRoute(param1:int) : void
      {
         if(m_routeLayer)
         {
            m_routeLayer.updateByPointId(param1);
         }
      }
   }
}

