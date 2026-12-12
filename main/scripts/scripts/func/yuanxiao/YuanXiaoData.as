package func.yuanxiao
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import render.role.Player4Story;
   import ui.prompt.PromptControl;
   
   public class YuanXiaoData
   {
      
      private static var m_instance:YuanXiaoData;
      
      private var m_objInfo:Object;
      
      private var m_objDropItem:Object;
      
      private var m_iCurPass:int;
      
      private var m_iLeaveTime:int;
      
      private var m_iCurYuanXiaoNum:int;
      
      private var m_iCurAddNum1:int;
      
      private var m_iCurAddNum2:int;
      
      private var m_iPlayerSpeed:int = 305;
      
      private var m_iPlayerAdd:int;
      
      private const m_iAllPlayNum:int = 7;
      
      private var m_bLarge:Boolean = false;
      
      private var m_bIsAddTime:Boolean = false;
      
      private var m_bIsAddMovie:Boolean = false;
      
      private var m_iItemObj:Object;
      
      private var m_iDropItemTime:int = 1300;
      
      private var m_iDropTime:int;
      
      private var m_iCurPlayTime:int;
      
      private var m_iAddTime:int;
      
      private var m_arrDrop:Array = [];
      
      private var m_iCurSeverPass:int;
      
      private var m_iCurScore:int;
      
      private var m_iHasPlayNum:int;
      
      private var m_iEndPass:int;
      
      public function YuanXiaoData()
      {
         super();
         m_objInfo = Global.g_ResourcesManager.getResXMLObject("propYuanxiaoGame");
         m_objDropItem = Global.g_ResourcesManager.getResXMLObject("propYuanxiaoItem");
      }
      
      public static function getInstance() : YuanXiaoData
      {
         if(m_instance == null)
         {
            m_instance = new YuanXiaoData();
         }
         return m_instance;
      }
      
      public function onGetPassInfoByPassId(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_objInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.PassId);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function onGetDropInfoById(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_objDropItem)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.ID);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get iCurPass() : int
      {
         return m_iCurPass;
      }
      
      public function set iCurPass(param1:int) : void
      {
         m_iCurPass = param1;
      }
      
      public function get iLeaveTime() : int
      {
         return m_iLeaveTime;
      }
      
      public function set iLeaveTime(param1:int) : void
      {
         m_iLeaveTime = param1;
      }
      
      public function get iCurYuanXiaoNum() : int
      {
         return m_iCurYuanXiaoNum + m_iCurAddNum1 + m_iCurAddNum2;
      }
      
      public function set iCurYuanXiaoNum(param1:int) : void
      {
         m_iCurYuanXiaoNum = param1;
      }
      
      public function set iCurAddNum1(param1:int) : void
      {
         m_iCurAddNum1 = param1;
      }
      
      public function get iCurAddNum1() : int
      {
         return m_iCurAddNum1;
      }
      
      public function set iCurAddNum2(param1:int) : void
      {
         m_iCurAddNum2 = param1;
      }
      
      public function get iCurAddNum2() : int
      {
         return m_iCurAddNum2;
      }
      
      public function onAddYuanXiaoNum() : void
      {
         m_iCurYuanXiaoNum += m_iCurAddNum1 + m_iCurAddNum2;
         var _loc1_:int = this.onGetCurPassMaxScore();
         if(m_iCurYuanXiaoNum > _loc1_)
         {
            m_iCurYuanXiaoNum = _loc1_;
         }
         m_iCurAddNum1 = 0;
         m_iCurAddNum2 = 0;
      }
      
      public function onGetCurPassMaxScore() : int
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = this.m_iCurPass;
         _loc2_ = this.onGetPassInfoByPassId(_loc1_);
         if(_loc2_)
         {
            _loc3_ += int(_loc2_.MaxScore);
         }
         return _loc3_;
      }
      
      public function get iPlayerSpeed() : int
      {
         if(m_bIsAddMovie)
         {
            return m_iPlayerSpeed + m_iPlayerAdd;
         }
         return m_iPlayerSpeed;
      }
      
      public function get iLarge() : Boolean
      {
         return m_bLarge;
      }
      
      public function set iLarge(param1:Boolean) : void
      {
         m_bLarge = param1;
      }
      
      public function get bIsAddTime() : Boolean
      {
         return m_bIsAddTime;
      }
      
      public function set bIsAddTime(param1:Boolean) : void
      {
         m_bIsAddTime = param1;
      }
      
      public function get bIsAddMovie() : Boolean
      {
         return m_bIsAddMovie;
      }
      
      public function set bIsAddMovie(param1:Boolean) : void
      {
         m_bIsAddMovie = param1;
      }
      
      public function isResetToolState() : void
      {
         this.bIsAddTime = false;
         this.bIsAddMovie = false;
         this.iLarge = false;
      }
      
      public function getToolMoneyByIndex(param1:int) : int
      {
         var _loc2_:Object = this.onGetPassInfoByPassId(this.iCurPass);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().debugText("道具价格有问题哦");
            return 0;
         }
         var _loc3_:Array = String(_loc2_.ToolsPrice).split(/,/);
         if(_loc3_.length < 3)
         {
            PromptControl.getInstance().debugText("道具价格有问题哦");
            return 0;
         }
         return int(_loc3_[param1 - 1]);
      }
      
      public function getCurPassTime() : int
      {
         if(m_bIsAddTime)
         {
            return m_iCurPlayTime + m_iAddTime;
         }
         return m_iCurPlayTime;
      }
      
      public function onSetDropItemNum() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = this.onGetPassInfoByPassId(this.m_iCurPass);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().debugText("这关要掉落多少个大元宵 有问题 看看了");
            return;
         }
         m_iItemObj = {};
         var _loc1_:String = String(_loc2_.ItemCount);
         addItemToList(m_iItemObj,_loc1_);
         if(this.bIsAddTime)
         {
            _loc1_ = String(_loc2_.AddItem);
            addItemToList(m_iItemObj,_loc1_);
         }
         m_iAddTime = int(_loc2_.AddTime);
         m_iCurPlayTime = int(_loc2_.Time);
         m_iPlayerSpeed = int(_loc2_.PlayerSpeed);
         m_iPlayerAdd = int(_loc2_.AddSpeed);
         m_iDropTime = 0;
         for each(var _loc4_:int in m_iItemObj)
         {
            _loc3_ += _loc4_;
         }
      }
      
      private function addItemToList(param1:Object, param2:String) : void
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Array = param2.split(/;/);
         for each(var _loc4_:String in _loc3_)
         {
            _loc5_ = _loc4_.split(/,/);
            if(param1.hasOwnProperty(_loc5_[0]))
            {
               _loc6_ = int(param1[_loc5_[0]]);
               _loc6_ = _loc6_ + int(_loc5_[1]);
               param1[_loc5_[0]] = _loc6_;
            }
            else
            {
               _loc6_ = int(_loc5_[1]);
               param1[_loc5_[0]] = _loc6_;
            }
         }
      }
      
      public function isAddItem(param1:int) : Boolean
      {
         m_iDropTime += param1;
         if(m_iDropTime > m_iDropItemTime)
         {
            m_iDropTime = 0;
            return true;
         }
         return false;
      }
      
      public function onRandomDropItem() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc2_ in m_iItemObj)
         {
            _loc1_ += _loc2_;
         }
         var _loc4_:int = Math.random() * _loc1_;
         _loc1_ = 0;
         for(var _loc3_:String in m_iItemObj)
         {
            _loc2_ = int(m_iItemObj[_loc3_]);
            _loc1_ += _loc2_;
            if(_loc4_ < _loc1_)
            {
               _loc2_--;
               m_iItemObj[_loc3_] = _loc2_;
               return int(_loc3_);
            }
         }
         return 0;
      }
      
      public function onGetDropItemUI(param1:int) : Player4Story
      {
         var _loc3_:Array = null;
         var _loc2_:Player4Story = null;
         if(m_arrDrop.hasOwnProperty(param1))
         {
            _loc3_ = m_arrDrop[param1];
            _loc2_ = onShitArr(_loc3_);
            if(_loc2_ == null)
            {
               _loc2_ = makeDropItem(param1);
            }
         }
         else
         {
            m_arrDrop[param1] = [];
            _loc2_ = makeDropItem(param1);
         }
         return _loc2_;
      }
      
      private function makeDropItem(param1:int) : Player4Story
      {
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.h = 0;
         _loc2_.panelDir = 1;
         _loc2_.name = "";
         _loc2_.actID = 1;
         _loc2_.soulID = param1;
         _loc2_.classID = _loc2_.soulID;
         _loc2_.HP = 99999;
         _loc2_.maxHP = 99999;
         var _loc3_:Player4Story = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         _loc3_.reset(_loc2_);
         _loc3_.stopRenderShadowAndName(true);
         return _loc3_;
      }
      
      public function gcDropItem(param1:Player4Story) : void
      {
         var _loc3_:Array = null;
         var _loc2_:PlayerData = PlayerData(param1.data);
         if(_loc2_ == null)
         {
            return;
         }
         if(m_arrDrop.hasOwnProperty(_loc2_.soulID))
         {
            _loc3_ = m_arrDrop[_loc2_.soulID];
            onPushArr(_loc3_,param1);
         }
         else
         {
            m_arrDrop[_loc2_.soulID] = [];
            _loc3_ = m_arrDrop[_loc2_.soulID];
            onPushArr(_loc3_,param1);
         }
      }
      
      private function onPushArr(param1:Array, param2:Player4Story) : void
      {
         if(param1.length < 8)
         {
            param1.push(param2);
         }
      }
      
      private function onShitArr(param1:Array) : Player4Story
      {
         if(param1.length > 0)
         {
            return param1.shift();
         }
         return null;
      }
      
      public function onReStartGame() : void
      {
         m_iCurPass = 0;
         m_iCurYuanXiaoNum = 0;
         m_iCurAddNum1 = 0;
         m_iCurAddNum2 = 0;
         isResetToolState();
      }
      
      public function onGetSeverData(param1:int, param2:int, param3:int) : void
      {
         m_iCurSeverPass = param1;
         m_iCurScore = param2;
         m_iHasPlayNum = param3;
         this.iLeaveTime = 3 - m_iHasPlayNum;
         YuanXiaoControl.getInstance().onStartOtherGame();
      }
      
      public function getFinishRewardText() : String
      {
         var _loc5_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:Object = onGetPassInfoByPassId(m_iCurSeverPass);
         if(!_loc4_ || !_loc4_.RewardList)
         {
            return "闯关成功";
         }
         var _loc2_:Array = [];
         var _loc6_:Array = String(_loc4_.RewardList).split(";");
         for each(var _loc1_:String in _loc6_)
         {
            _loc5_ = _loc1_.split(",");
            if(!(_loc5_.length < 2 || int(_loc5_[0]) <= 0 || int(_loc5_[1]) <= 0))
            {
               _loc3_ = GameData.g_propList.getProp(int(_loc5_[0]));
               if(!_loc3_ || !_loc3_.name)
               {
                  return "闯关成功，奖励已发放";
               }
               _loc2_.push(_loc3_.name + "x" + int(_loc5_[1]));
            }
         }
         return _loc2_.length > 0 ? "闯关成功，获得" + _loc2_.join("、") : "闯关成功";
      }
      
      public function get iEndPass() : int
      {
         return m_iEndPass;
      }
      
      public function set iEndPass(param1:int) : void
      {
         m_iEndPass = param1;
      }
   }
}

