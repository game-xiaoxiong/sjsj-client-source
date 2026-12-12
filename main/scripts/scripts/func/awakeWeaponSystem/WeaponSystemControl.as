package func.awakeWeaponSystem
{
   import control.TimeManage;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.geom.Point;
   import func.awakeWeaponSystem.configData.WeaponSynthConfigData;
   import func.awakeWeaponSystem.configData.WeaponSynthConfigDataItem;
   import func.awakeWeaponSystem.protocal.SoulAwakeInfo;
   import func.awakeWeaponSystem.protocal.WeaponMaterialSend;
   import func.awakeWeaponSystem.ui.AwakeSkillPrePanel;
   import func.awakeWeaponSystem.ui.BackPackMaterialPanel;
   import func.awakeWeaponSystem.ui.MaterialInfoPanel;
   import func.awakeWeaponSystem.ui.StarUpSuccessPanel;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.animation.AnimationItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class WeaponSystemControl
   {
      
      private static var g_instance:WeaponSystemControl;
      
      private var m_isOpen:Boolean = false;
      
      private var m_infoPanel:MaterialInfoPanel;
      
      private var m_backPackPanel:BackPackMaterialPanel;
      
      private var m_starSuccessPanel:StarUpSuccessPanel;
      
      private var m_skillPrePanel:AwakeSkillPrePanel;
      
      private var m_awakeSlotIndex:int;
      
      private var m_lockPutIn:Boolean = false;
      
      private var m_putInTickCount:int = 2;
      
      private var m_stepList:Vector.<PropBaseData>;
      
      public function WeaponSystemControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_infoPanel = new MaterialInfoPanel();
         m_backPackPanel = new BackPackMaterialPanel();
         m_starSuccessPanel = new StarUpSuccessPanel();
         m_skillPrePanel = new AwakeSkillPrePanel();
      }
      
      public static function getInstance() : WeaponSystemControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeaponSystemControl();
         return g_instance;
      }
      
      public function get stepList() : Vector.<PropBaseData>
      {
         return m_stepList;
      }
      
      public function set stepList(param1:Vector.<PropBaseData>) : void
      {
         m_stepList = param1;
      }
      
      public function open() : void
      {
         isOpen = true;
      }
      
      public function openSkillPrePanel() : void
      {
         m_skillPrePanel.show();
      }
      
      private function get isOpen() : Boolean
      {
         return m_isOpen;
      }
      
      private function set isOpen(param1:Boolean) : void
      {
         m_isOpen = param1;
         SoulControl.getInstance().enableWeaponSystem(param1);
      }
      
      public function openMaterialInfoPanel(param1:PropBaseData, param2:int) : void
      {
         m_infoPanel.showByRootProp(param1);
         m_awakeSlotIndex = param2;
      }
      
      public function pushProp(param1:int = 5000) : void
      {
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1);
         m_infoPanel.dumpOrPush(_loc2_);
      }
      
      public function checkCanSynth(param1:PropBaseData) : Boolean
      {
         if(WeaponSynthConfigData.getInstance().getItem(param1.itemId) == null)
         {
            return false;
         }
         return true;
      }
      
      public function openStarUpSuccess(param1:SoulSlotData = null, param2:int = 4) : void
      {
         if(param2 >= 5)
         {
            startStarMovie(1);
         }
         else
         {
            startStarMovie(0);
         }
      }
      
      private function startStarFullMovie() : void
      {
      }
      
      private function startStarMovie(param1:int = 0) : void
      {
         SoulControl.getInstance().startStarUp(param1);
      }
      
      public function requestSynth(param1:int) : void
      {
         WeaponMaterialSend.request_synth_awake_ball(param1);
      }
      
      public function requestPutIn() : void
      {
         if(m_lockPutIn)
         {
            PromptControl.getInstance().autoDestroyText("武器过热，请等待 " + m_putInTickCount + "秒 冷却时间");
         }
         else
         {
            m_putInTickCount = 2;
            WeaponMaterialSend.request_soul_set_awake_ball(SoulModel.getInstance().curShowSoul.slotId,m_awakeSlotIndex + 1);
            m_lockPutIn = true;
            TimeManage.getInstance().add(1000,unLockPutIn);
         }
      }
      
      private function unLockPutIn() : void
      {
         m_putInTickCount = m_putInTickCount - 1;
         if(m_putInTickCount <= 0)
         {
            m_lockPutIn = false;
         }
      }
      
      public function checkIsPutIn(param1:SoulSlotData, param2:int) : Boolean
      {
         try
         {
            if(param1.ball.awakeBallList[param2] != null && param1.ball.awakeBallList[param2] != 0)
            {
               return true;
            }
            return false;
         }
         catch(error:Error)
         {
            var _loc6_:Boolean = false;
         }
         return _loc6_;
      }
      
      public function updatePanels() : void
      {
         m_infoPanel.readyToUpdateWhenMainData();
         SoulControl.getInstance().updateWeaponPanel();
         m_backPackPanel.readyToUpdateWhenMainData();
      }
      
      public function receiveSynthResult(param1:int, param2:int) : void
      {
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc3_:WeaponSynthConfigDataItem = null;
         var _loc4_:int = 0;
         var _loc8_:Array = null;
         var _loc5_:IFlow = null;
         if(param2 == 0)
         {
            _loc6_ = [];
            _loc7_ = [];
            _loc3_ = WeaponSynthConfigData.getInstance().getItemById(param1);
            _loc4_ = int(_loc3_.synthVec.length);
            if(_loc4_ == 3)
            {
               _loc6_ = [new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(565,299)),new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(715,299)),new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(630,299))];
               _loc7_ = [new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,600,0],new Point(565,299),new Point(614,209)),new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,600,0],new Point(715,299),new Point(614,209)),new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,600,0],new Point(630,299),new Point(614,209))];
            }
            _loc8_ = [[_loc6_],[_loc7_]];
            _loc5_ = AnimationFactory.getAnimationByParam(_loc8_);
            _loc5_.start();
         }
      }
      
      public function receivePutIn(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               m_infoPanel.hide();
               break;
            case 1:
               m_infoPanel.hide();
         }
      }
      
      public function receiveAwakeInfo(param1:int, param2:SoulAwakeInfo) : void
      {
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.ball.awakeBallList = param2.awakeBallHash;
         if(param2.awakeLevel - _loc3_.ball.awakeLevel == 1 || param2.awakeLevel >= 5)
         {
            openStarUpSuccess(_loc3_,param2.awakeLevel);
         }
         _loc3_.ball.awakeLevel = param2.awakeLevel;
         updatePanels();
         SoulAttrCalculater.getInstance().calcAttr(_loc3_.ball);
         SoulControl.getInstance().updateSoulAttr();
      }
      
      public function openBackPanel() : void
      {
         m_backPackPanel.show();
      }
      
      public function checkIsOpen() : Boolean
      {
         return m_isOpen;
      }
      
      public function requestForceStarup(param1:int) : void
      {
         WeaponMaterialSend.request_force_star_up(param1);
      }
   }
}

