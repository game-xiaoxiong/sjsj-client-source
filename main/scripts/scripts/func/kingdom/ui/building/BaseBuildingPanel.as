package func.kingdom.ui.building
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.CampBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import net.protocol.kingdom.KingdomSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class BaseBuildingPanel extends F_window
   {
      
      private static var g_nameArr:Array;
      
      protected var m_buildingId:int;
      
      protected var m_currentPage:int;
      
      protected var m_total:int;
      
      private var m_mcIcon:MovieClip;
      
      private var m_textLevel:F_label;
      
      private var m_btnLevelUp:F_button;
      
      private var m_btnOneKey:F_button;
      
      private var m_mcLevelUp:MovieClip;
      
      private var m_mcOneKey:MovieClip;
      
      private var m_mcShining:MovieClip;
      
      private var m_levelUpTip:F_itemTip;
      
      private var m_preIconLevel:int = -1;
      
      public function BaseBuildingPanel(param1:int, param2:MovieClip = null)
      {
         this.m_buildingId = param1;
         super(param2);
      }
      
      public static function get NAME_ARR() : Array
      {
         if(!g_nameArr)
         {
            g_nameArr = [];
            g_nameArr[5] = "CampBroke";
            g_nameArr[1] = "Home";
            g_nameArr[7] = "Tower";
            g_nameArr[6] = "Wall";
            g_nameArr[3] = "Food";
            g_nameArr[2] = "Stone";
            g_nameArr[4] = "Storage";
            g_nameArr[101] = "Magic";
            g_nameArr[10] = "Rest";
         }
         return g_nameArr;
      }
      
      public function set buildingId(param1:int) : void
      {
         m_buildingId = param1;
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["KingdomLevel"];
      }
      
      override public function show() : void
      {
         super.show();
         this.update();
      }
      
      override protected function createChildren() : void
      {
         initName();
         super.createChildren();
         this.update();
      }
      
      protected function initName() : void
      {
         var _loc1_:int = KingdomModule.getInstance().getClassType(m_buildingId);
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_BuildingLevel_" + NAME_ARR[_loc1_] + "_Mc") as MovieClip;
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2 - 20;
         m_mcIcon = m_mainView["fla_mcIcon"] as MovieClip;
         m_textLevel = new F_label(m_mainView["fla_textLevel"] as TextField);
         m_textLevel.bold = true;
         m_mcLevelUp = m_mainView["fla_mcLevelUp"];
         m_mcShining = m_mcLevelUp["fla_mcShining"];
         m_mcShining.stop();
         m_mcShining.visible = false;
         m_mcShining.mouseEnabled = false;
         m_mcShining.mouseChildren = false;
         this.pushMovingObject(m_mcShining);
         m_levelUpTip = new F_itemTip(m_mcLevelUp);
         m_btnLevelUp = new F_button(m_mcLevelUp["fla_btnLevelUp"] as SimpleButton);
         m_btnLevelUp.addEventListener("click",onClickLevelUp);
         if(m_mainView["fla_oneKey"])
         {
            m_btnOneKey = new F_button(m_mainView["fla_oneKey"] as SimpleButton);
            m_btnOneKey.addEventListener("click",onClickOneKey);
         }
      }
      
      private function onClickLevelUp(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().requestLevelUp(this.m_buildingId);
      }
      
      private function onClickOneKey(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:Boolean = false;
         _loc6_ = 1;
         while(_loc6_ < m_total + 1)
         {
            _loc5_ = _loc3_.getGridInfoByIndex(_loc6_);
            if(_loc5_ && _loc5_.length > 0)
            {
               if(_loc5_[1] > 0 && _loc4_ > _loc5_[1])
               {
                  _loc2_ = true;
                  KingdomSend.requestRetriveProduct(this.m_buildingId,_loc6_);
               }
            }
            _loc6_++;
         }
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("当前没有可收获");
         }
      }
      
      public function update(param1:int = 0) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(param1 != m_buildingId && param1 != 0)
         {
            return;
         }
         var _loc2_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
         if(this.m_mcIcon)
         {
            if(m_preIconLevel != _loc2_.iconLevel)
            {
               m_preIconLevel = _loc2_.iconLevel;
               this.m_mcIcon.gotoAndStop(m_preIconLevel);
            }
         }
         this.m_textLevel.text = "Lv." + _loc2_.level;
         var _loc6_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(this.m_buildingId,_loc2_.level);
         var _loc3_:String = "";
         if(!_loc6_ || _loc6_.length == 0)
         {
            _loc3_ += "已满级";
         }
         else
         {
            _loc3_ += "<p>下一等级:" + (_loc2_.level + 1) + "</p>";
            if(this.m_buildingId != 1 && this.m_buildingId != 101)
            {
               _loc7_ = KingdomDataControl.getInstance().getBuildingLevel(1);
               if(_loc7_ >= _loc2_.level + 1)
               {
                  _loc3_ += "<p>需要主城" + (_loc2_.level + 1) + "级</p>";
               }
               else
               {
                  _loc3_ += "<p><font color=\'#ff0000\'>需要主城" + (_loc2_.level + 1) + "级</font></p>";
               }
            }
            _loc3_ += "<p>升级消耗:</p>";
            if(_loc6_[34] > 0)
            {
               _loc5_ = KingdomDataControl.getInstance().getResNumByType(34);
               if(_loc5_ >= _loc6_[34])
               {
                  _loc3_ += "<p>肉块:" + _loc6_[34] + "</p>";
               }
               else
               {
                  _loc3_ += "<p><font color=\'#ff0000\'>肉块:" + _loc6_[34] + "</font></p>";
               }
            }
            if(_loc6_[33] > 0)
            {
               _loc4_ = KingdomDataControl.getInstance().getResNumByType(33);
               if(_loc4_ >= _loc6_[33])
               {
                  _loc3_ += "<p>石料:" + _loc6_[33] + "</p>";
               }
               else
               {
                  _loc3_ += "<p><font color=\'#ff0000\'>石料:" + _loc6_[33] + "</font></p>";
               }
            }
            if(_loc6_[30049] > 0)
            {
               _loc8_ = KingdomDataControl.getInstance().getResNumByType(30049);
               if(_loc8_ >= _loc6_[30049])
               {
                  _loc3_ += "<p>好友捐赠石料:" + _loc6_[30049] + "</p>";
               }
               else
               {
                  _loc3_ += "<p><font color=\'#ff0000\'>好友捐赠石料:" + _loc6_[30049] + "</font></p>";
               }
            }
            if(_loc2_ as CampBuildingData)
            {
               if((_loc2_ as CampBuildingData).trainStatus != 1)
               {
                  _loc3_ += "<p><font color=\'#ff0000\'>训练中无法升级</font></p>";
               }
            }
         }
         m_levelUpTip.tipContent = _loc3_;
         var _loc9_:int = KingdomDataControl.getInstance().checkCanLevelUp(this.m_buildingId);
         if(_loc9_ == 0)
         {
            m_mcShining.visible = true;
            m_mcShining.play();
         }
         else
         {
            m_mcShining.visible = false;
            m_mcShining.stop();
         }
      }
   }
}

