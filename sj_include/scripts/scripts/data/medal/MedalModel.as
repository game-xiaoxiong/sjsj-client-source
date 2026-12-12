package data.medal
{
   import cfg.Global;
   import event.LocalEvent;
   
   public class MedalModel
   {
      
      private static const _instance:MedalModel = new MedalModel();
      
      private var m_point:int;
      
      private var m_medalArr:Array;
      
      private var m_medalRec:Array;
      
      private var m_medalList:Vector.<MedalData>;
      
      private var m_medalListPro:Vector.<MedalData>;
      
      private var m_medalLevelList:Vector.<MedalLevelData>;
      
      private var m_medalItemList:Vector.<MedalItemData>;
      
      private var m_medalDegreeList:Vector.<MedalDegreeData>;
      
      private var m_medalDegreeLevelList:Vector.<MedalDegreeLevelData>;
      
      private var m_medalActDegreeList:Vector.<MedalDegreeData>;
      
      private var m_daily:int;
      
      private var m_weekly:int;
      
      private var m_listDai:Array;
      
      private var m_listWee:Array;
      
      private var m_pointMedal:int;
      
      private var m_achieveSortList:Vector.<MedalDegreeData>;
      
      public var passMissList:Array;
      
      private var taskCfgList:Array = [];
      
      public function MedalModel()
      {
         super();
         this.m_medalArr = new Array();
         this.m_medalList = new Vector.<MedalData>();
         this.m_medalListPro = new Vector.<MedalData>();
         this.m_medalLevelList = new Vector.<MedalLevelData>();
         this.m_medalItemList = new Vector.<MedalItemData>();
         this.m_medalDegreeList = new Vector.<MedalDegreeData>();
         this.m_medalDegreeLevelList = new Vector.<MedalDegreeLevelData>();
         this.m_medalActDegreeList = new Vector.<MedalDegreeData>();
         this.m_listDai = new Array();
         this.m_listWee = new Array();
         this.m_achieveSortList = new Vector.<MedalDegreeData>();
      }
      
      public static function getInstance() : MedalModel
      {
         return _instance;
      }
      
      public function receiveDayAndWeek(param1:int, param2:int) : void
      {
         this.m_daily = param1;
         this.m_weekly = param2;
         this.checkRewardCount();
      }
      
      public function updatePoint(param1:int) : void
      {
         this.m_point = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_POINT_UP));
      }
      
      public function addPoint(param1:int) : void
      {
         this.m_point += param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_POINT_UP));
      }
      
      public function updateMedal(param1:Vector.<MedalData>) : void
      {
         this.m_medalListPro = param1;
      }
      
      public function updateMedalArr(param1:Array) : void
      {
         this.m_medalArr = param1;
      }
      
      public function updateMedalRec(param1:Array) : void
      {
         this.m_medalRec = param1;
      }
      
      public function updateMedalLevel(param1:Vector.<MedalLevelData>) : void
      {
         this.m_medalLevelList = param1;
      }
      
      public function updateMedalItem(param1:Vector.<MedalItemData>) : void
      {
         this.m_medalItemList = param1;
      }
      
      public function updateMedalDegree(param1:Vector.<MedalDegreeData>) : void
      {
         this.m_medalDegreeList = param1;
      }
      
      public function updateMedalDegreeLevel(param1:Vector.<MedalDegreeLevelData>) : void
      {
         this.m_medalDegreeLevelList = param1;
      }
      
      public function updateActDegree(param1:Array, param2:Array, param3:Array, param4:int, param5:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:MedalDegreeData = null;
         var _loc13_:MedalDegreeData = null;
         this.m_daily = param4;
         this.m_weekly = param5;
         this.m_listDai.splice(0,this.m_listDai.length);
         this.m_listWee.splice(0,this.m_listWee.length);
         this.m_medalActDegreeList.splice(0,this.m_medalActDegreeList.length);
         this.m_achieveSortList.splice(0,this.m_achieveSortList.length);
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc7_ = 0;
            while(_loc7_ < this.m_medalDegreeLevelList.length)
            {
               if(param2[_loc6_][0] == this.m_medalDegreeLevelList[_loc7_].level && this.m_medalDegreeLevelList[_loc7_].period == 1)
               {
                  _loc10_ = new Array();
                  _loc10_.push(this.m_medalDegreeLevelList[_loc7_].point,param2[_loc6_][1],this.m_medalDegreeLevelList[_loc7_].res,param2[_loc6_][0]);
                  this.m_listDai.push(_loc10_);
               }
               _loc7_++;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param3.length)
         {
            _loc7_ = 0;
            while(_loc7_ < this.m_medalDegreeLevelList.length)
            {
               if(param3[_loc6_][0] == this.m_medalDegreeLevelList[_loc7_].level && this.m_medalDegreeLevelList[_loc7_].period == 2)
               {
                  _loc11_ = new Array();
                  _loc11_.push(this.m_medalDegreeLevelList[_loc7_].point,param3[_loc6_][1],this.m_medalDegreeLevelList[_loc7_].res,param3[_loc6_][0]);
                  this.m_listWee.push(_loc11_);
               }
               _loc7_++;
            }
            _loc6_++;
         }
         var _loc8_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc12_ = new MedalDegreeData();
            _loc12_.type = param1[_loc6_][0];
            _loc12_.Id = param1[_loc6_][1];
            _loc12_.proNow = param1[_loc6_][2];
            _loc12_.fin = param1[_loc6_][3];
            _loc7_ = 0;
            while(_loc7_ < this.m_medalDegreeList.length)
            {
               if(this.m_medalDegreeList[_loc7_].Id == _loc12_.Id)
               {
                  _loc12_.name = this.m_medalDegreeList[_loc7_].name;
                  _loc12_.desc = this.m_medalDegreeList[_loc7_].desc;
                  _loc12_.prog = this.m_medalDegreeList[_loc7_].prog;
                  _loc12_.point = this.m_medalDegreeList[_loc7_].point;
                  _loc12_.goType = this.m_medalDegreeList[_loc7_].goType;
                  _loc12_.goParam = this.m_medalDegreeList[_loc7_].goParam;
                  _loc12_.sort = this.m_medalDegreeList[_loc7_].sort;
                  _loc8_.push([_loc12_.Id,_loc12_.name,_loc12_.desc,_loc12_.prog,_loc12_.point,_loc12_.goType,_loc12_.goParam,_loc12_.sort,_loc12_.proNow,_loc12_.fin,_loc12_.type]);
               }
               _loc7_++;
            }
            this.taskCfgList = _loc8_;
            _loc8_.sort(this.compareTask);
            this.m_medalActDegreeList.push(_loc12_);
            _loc6_++;
         }
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc13_ = new MedalDegreeData();
            _loc13_.type = _loc8_[_loc9_][10];
            _loc13_.Id = _loc8_[_loc9_][0];
            _loc13_.proNow = _loc8_[_loc9_][8];
            _loc13_.fin = _loc8_[_loc9_][9];
            _loc13_.name = _loc8_[_loc9_][1];
            _loc13_.desc = _loc8_[_loc9_][2];
            _loc13_.prog = _loc8_[_loc9_][3];
            _loc13_.point = _loc8_[_loc9_][4];
            _loc13_.goType = _loc8_[_loc9_][5];
            _loc13_.goParam = _loc8_[_loc9_][6];
            _loc13_.sort = _loc8_[_loc9_][7];
            this.m_achieveSortList.push(_loc13_);
            _loc9_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_GET_REMAIN_ACT));
         this.checkRewardCount();
      }
      
      public function getTaskCFG(param1:int) : Array
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this.taskCfgList)
         {
            _loc3_ = int(_loc2_[0]);
            if(param1 == _loc3_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc3_:int = this.checkStarTaskStatus(param1);
         var _loc4_:int = this.checkStarTaskStatus(param2);
         if(_loc3_ == _loc4_)
         {
            _loc5_ = this.getTaskCFG(param1[0]);
            _loc6_ = this.getTaskCFG(param2[0]);
            return int(_loc5_[7]) - int(_loc6_[7]);
         }
         return _loc3_ - _loc4_;
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc3_:Array = null;
         var _loc2_:int = 1;
         _loc3_ = this.getTaskCFG(param1[0]);
         var _loc4_:int = int(_loc3_[3]);
         if(param1[9] == 1)
         {
            _loc2_ = 0;
         }
         else if(param1[8] >= _loc4_)
         {
            _loc2_ = 2;
         }
         return _loc2_;
      }
      
      private function checkRewardCount() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this.m_listDai.length)
         {
            if(this.m_listDai[_loc4_][1] != 1 && this.m_listDai[_loc4_][0] <= this.m_daily)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.m_listWee.length)
         {
            if(this.m_listWee[_loc4_][1] != 1 && this.m_listWee[_loc4_][0] <= this.m_weekly)
            {
               _loc3_++;
            }
            _loc4_++;
         }
         Global.g_SpecialRewardControl.updateCount(5,_loc2_ + _loc3_,_loc2_,_loc3_);
      }
      
      public function getMed(param1:int) : MedalData
      {
         if(this.m_medalListPro == null)
         {
            return null;
         }
         if(this.m_medalListPro.length == 0)
         {
            return null;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.m_medalListPro.length)
         {
            if(this.m_medalListPro[_loc2_].Id == param1)
            {
               break;
            }
            _loc2_++;
         }
         return this.m_medalListPro[_loc2_];
      }
      
      public function updateMed(param1:Array, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:MedalData = null;
         this.m_medalList.splice(0,this.m_medalList.length);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = new MedalData();
            _loc5_.curPro = param1[_loc3_][3];
            _loc5_.rewarded = param1[_loc3_][2];
            _loc5_.finished = param1[_loc3_][1];
            _loc5_.Id = param1[_loc3_][0];
            _loc4_ = 0;
            while(_loc4_ < this.m_medalListPro.length)
            {
               if(_loc5_.Id == this.m_medalListPro[_loc4_].Id)
               {
                  _loc5_.name = this.m_medalListPro[_loc4_].name;
                  _loc5_.desc = this.m_medalListPro[_loc4_].desc;
                  _loc5_.point = this.m_medalListPro[_loc4_].point;
                  _loc5_.prog = this.m_medalListPro[_loc4_].prog;
                  _loc5_.type = this.m_medalListPro[_loc4_].type;
                  _loc5_.mainName = this.m_medalListPro[_loc4_].mainName;
               }
               _loc4_++;
            }
            this.m_medalList.push(_loc5_);
            _loc3_++;
         }
         this.m_pointMedal = param2;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_GET_REMAIN_MED));
      }
      
      public function updateAch(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               if(this.m_medalItemList[_loc2_].id == param1[_loc3_][0])
               {
                  if(param1[_loc3_][1] == 1)
                  {
                     this.m_medalItemList[_loc2_].state = 2;
                  }
                  if(param1[_loc3_][1] == 0 && param1[_loc3_][2] == 1)
                  {
                     this.m_medalItemList[_loc2_].state = 1;
                  }
                  if(param1[_loc3_][1] == 0 && param1[_loc3_][2] == 0)
                  {
                     this.m_medalItemList[_loc2_].state = 0;
                  }
               }
               _loc3_++;
            }
            _loc2_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_GET_REMAIN_ACH));
      }
      
      public function updateAward(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         if(param2 == 1)
         {
            _loc4_ = 0;
            while(_loc4_ < 4 && _loc4_ < this.m_listDai.length)
            {
               if(this.m_listDai[_loc4_][3] == param1)
               {
                  this.m_listDai[_loc4_][1] = 1;
                  break;
               }
               _loc4_++;
            }
         }
         else if(param2 == 2)
         {
            _loc4_ = 0;
            while(_loc4_ < 4 && _loc4_ < this.m_listWee.length)
            {
               if(this.m_listWee[_loc4_][3] == param1)
               {
                  this.m_listWee[_loc4_][1] = 1;
                  break;
               }
               _loc4_++;
            }
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_GET_REMAIN_ACT));
         this.checkRewardCount();
      }
      
      public function updateAchAward(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc3_].level == param1)
            {
               this.m_medalItemList[_loc3_].state = 2;
               break;
            }
            _loc3_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ACHIEVE_GET_REMAIN_ACH));
      }
      
      public function get daily() : int
      {
         return this.m_daily;
      }
      
      public function getPoint1(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].point <= param1 && this.m_medalItemList[_loc2_].point > _loc3_ && this.m_medalItemList[_loc2_].type == 1)
            {
               _loc3_ = this.m_medalItemList[_loc2_].point;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getPoint1Top(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].point >= param1 && this.m_medalItemList[_loc2_].type == 1)
            {
               if(this.m_medalItemList[_loc2_].point < _loc3_ || _loc3_ == 0)
               {
                  _loc3_ = this.m_medalItemList[_loc2_].point;
               }
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getPoint2(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].point <= param1 && this.m_medalItemList[_loc2_].point > _loc3_ && this.m_medalItemList[_loc2_].type == 2)
            {
               _loc3_ = this.m_medalItemList[_loc2_].point;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getIcn1(param1:int) : MedalItemData
      {
         var _loc2_:int = 0;
         var _loc3_:MedalItemData = null;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].point == param1 && this.m_medalItemList[_loc2_].type == 1)
            {
               _loc3_ = this.m_medalItemList[_loc2_];
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getIcn2(param1:int) : MedalItemData
      {
         var _loc2_:int = 0;
         var _loc3_:MedalItemData = null;
         _loc2_ = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].point == param1 && this.m_medalItemList[_loc2_].type == 2)
            {
               _loc3_ = this.m_medalItemList[_loc2_];
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function get point() : int
      {
         return this.m_point;
      }
      
      public function get weekly() : int
      {
         return this.m_weekly;
      }
      
      public function get list1() : Array
      {
         return this.m_listDai;
      }
      
      public function get list2() : Array
      {
         return this.m_listWee;
      }
      
      public function get medalListPro() : Vector.<MedalData>
      {
         return this.m_medalListPro;
      }
      
      public function get medalRec() : Array
      {
         return this.m_medalRec;
      }
      
      public function get medalArr() : Array
      {
         return this.m_medalArr;
      }
      
      public function get medalLevelList() : Vector.<MedalLevelData>
      {
         return this.m_medalLevelList;
      }
      
      public function get medalItemList() : Vector.<MedalItemData>
      {
         return this.m_medalItemList;
      }
      
      public function get medalItemList2() : Vector.<MedalItemData>
      {
         var _loc1_:Vector.<MedalItemData> = null;
         _loc1_ = new Vector.<MedalItemData>();
         var _loc2_:int = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].type == 2)
            {
               _loc1_.push(this.m_medalItemList[_loc2_]);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get medalItemList1() : Vector.<MedalItemData>
      {
         var _loc1_:Vector.<MedalItemData> = null;
         _loc1_ = new Vector.<MedalItemData>();
         var _loc2_:int = 0;
         while(_loc2_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc2_].type == 1)
            {
               _loc1_.push(this.m_medalItemList[_loc2_]);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get medalDegreeList() : Vector.<MedalDegreeData>
      {
         return this.m_medalDegreeList;
      }
      
      public function get medalDegreeLevelList() : Vector.<MedalDegreeLevelData>
      {
         return this.m_medalDegreeLevelList;
      }
      
      public function get medalActDegreeList() : Vector.<MedalDegreeData>
      {
         return this.m_medalActDegreeList;
      }
      
      public function get AchieveSortList() : Vector.<MedalDegreeData>
      {
         return this.m_achieveSortList;
      }
      
      public function get medalList() : Vector.<MedalData>
      {
         return this.m_medalList;
      }
      
      public function get pointMedal() : int
      {
         return this.m_pointMedal;
      }
      
      public function updateMedProg(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         if(!this.m_medalList)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < this.m_medalList.length)
         {
            if(this.m_medalList[_loc3_].Id == param1)
            {
               this.m_medalList[_loc3_].curPro = param2;
               if(param2 == this.m_medalList[_loc3_].prog)
               {
                  this.m_medalList[_loc3_].finished = 1;
               }
            }
            _loc3_++;
         }
      }
      
      public function updateMedItem(param1:int) : void
      {
         var _loc2_:int = 0;
         if(!this.m_medalRec)
         {
            return;
         }
         this.m_medalRec[2] = this.m_medalRec[1];
         this.m_medalRec[1] = this.m_medalRec[0];
         this.m_medalRec[0] = param1;
         this.m_medalArr[this.m_medalArr.length] = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.MEDAL_LIST_CHANGED));
      }
      
      public function getMedalById(param1:int) : MedalItemData
      {
         var _loc2_:MedalItemData = null;
         var _loc3_:int = 0;
         while(_loc3_ < this.m_medalItemList.length)
         {
            if(this.m_medalItemList[_loc3_].id == param1)
            {
               _loc2_ = this.m_medalItemList[_loc3_];
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

