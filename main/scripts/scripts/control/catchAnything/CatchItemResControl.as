package control.catchAnything
{
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import module.AbsModule;
   import ui.steel.MakeWeaponRewardPanle;
   import ui.steel.MakerSteelData;
   
   public class CatchItemResControl extends AbsModule
   {
      
      private static var m_instance:CatchItemResControl;
      
      private var m_startLoad:Boolean;
      
      private var m_resNameDic:Dictionary = new Dictionary();
      
      private var m_readyLoadDic:Dictionary;
      
      private var m_catchItemDic:Dictionary = new Dictionary();
      
      private var m_rewardPanel:MakeWeaponRewardPanle;
      
      private var m_weaponId:int;
      
      public function CatchItemResControl()
      {
         super();
      }
      
      public static function getInstance() : CatchItemResControl
      {
         if(!m_instance)
         {
            m_instance = new CatchItemResControl();
         }
         return m_instance;
      }
      
      private function initModule() : void
      {
         m_startLoad = true;
         m_readyLoadDic = new Dictionary();
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         for(var _loc1_ in m_readyLoadDic)
         {
            addRes(m_readyLoadDic[_loc1_]);
            delete m_readyLoadDic[_loc1_];
         }
      }
      
      public function updateCatchItemByType(param1:int) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:CatchItemSubUI = null;
         if(m_catchItemDic[param1])
         {
            _loc2_ = m_catchItemDic[param1];
            for(var _loc4_ in _loc2_)
            {
               _loc3_ = _loc2_[_loc4_];
               _loc3_.readyToUpdate();
            }
         }
      }
      
      public function pushObjectOnContainer(param1:int, param2:int, param3:DisplayObjectContainer, param4:Number = 0, param5:Number = 0, param6:int = -1, param7:Object = null) : void
      {
         var _loc8_:* = null;
         switch(param2 - 1)
         {
            case 0:
               if(m_catchItemDic[1] == null)
               {
                  m_catchItemDic[1] = new Dictionary();
               }
         }
         if(_loc8_)
         {
            m_catchItemDic[param2][param1] = _loc8_;
            _loc8_.initPos(param3,param4,param5,param7);
         }
      }
      
      private function addRes(param1:CatchItemResData) : void
      {
      }
      
      public function onShowGetRewardTip(param1:int) : void
      {
         if(!MakerSteelData.instance.isStoveWeapon(param1))
         {
            return;
         }
         m_weaponId = param1;
         if(m_rewardPanel == null)
         {
            m_rewardPanel = new MakeWeaponRewardPanle();
         }
         m_rewardPanel.show();
      }
      
      public function get weaponId() : int
      {
         return m_weaponId;
      }
   }
}

