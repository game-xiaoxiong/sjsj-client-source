package control.mall
{
   import cfg.constCFG;
   import data.GameData;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   
   public class MallData
   {
      
      private var m_index:int;
      
      private var m_prop:PropBaseData;
      
      private var m_price:Number;
      
      private var m_origionPrice:int;
      
      private var m_hasCheckOrigionPrice:Boolean;
      
      private var m_oldPrice:int;
      
      private var m_sellState:int;
      
      private var m_curHeapNum:int;
      
      private var m_useTime:uint;
      
      private var m_frameState:int;
      
      private var m_mallID:int;
      
      private var m_specialRule:int;
      
      private var m_integral:int;
      
      private var m_shootScore:int;
      
      private var m_startTime:int;
      
      private var m_endTime:int;
      
      private var m_specialParam:Array;
      
      private var m_villageBuyCount:int;
      
      private var m_linkToSpecial:int;
      
      private var m_iGive:int;
      
      public function MallData(param1:Object = null)
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         super();
         if(Boolean(param1))
         {
            this.m_index = param1["Index"];
            this.m_mallID = constCFG.MALL_ALL;
            _loc2_ = int(param1["PropID"]);
            this.m_prop = NewPropDataList.g_propList.getProp(_loc2_);
            if(!this.m_prop)
            {
               this.m_prop = new PropFitData();
               this.m_prop.itemId = _loc2_;
               this.m_prop.name = "未配置" + _loc2_;
            }
            this.m_shootScore = param1["ShootScore"];
            this.m_integral = param1["Integral"];
            this.m_curHeapNum = param1["CurHeapNum"];
            this.m_price = param1["Price"];
            this.m_sellState = param1["SellState"];
            this.m_useTime = param1["Time"];
            this.m_frameState = param1["FrameState"];
            this.m_oldPrice = param1["originalPrice"];
            this.m_startTime = param1["StartTime"];
            this.m_endTime = param1["EndTime"];
            this.m_iGive = int(param1["Give"]);
            _loc3_ = String(param1["SpecialRule"]).split(",");
            this.m_specialRule = int(_loc3_[0]);
            this.m_specialParam = [];
            for(_loc4_ in _loc3_)
            {
               this.m_specialParam[int(_loc4_)] = int(_loc3_[_loc4_]);
            }
         }
      }
      
      public function get specialParam() : Array
      {
         return this.m_specialParam;
      }
      
      public function get shootScore() : int
      {
         return this.m_shootScore;
      }
      
      public function get integral() : int
      {
         return this.m_integral;
      }
      
      public function get oldPrice() : int
      {
         return this.m_oldPrice;
      }
      
      private function checkLinkToSpecial() : void
      {
         var _loc1_:int = this.getSpecialItemId();
         var _loc2_:MallData = MallDataControl.getInstance().getSpecialDataByItemId(2,_loc1_);
         if(Boolean(_loc2_))
         {
            this.m_linkToSpecial = _loc2_.index;
         }
         else
         {
            this.m_linkToSpecial = -1;
         }
      }
      
      private function getSpecialItemId() : int
      {
         var _loc1_:int = int(this.m_prop.itemId);
         if(Boolean(MallDataControl.GP_COUNT_SPECIAL_ITEM[_loc1_]))
         {
            return MallDataControl.GP_COUNT_SPECIAL_ITEM[_loc1_];
         }
         return _loc1_;
      }
      
      public function get linkToSpecial() : int
      {
         if(this.m_specialRule != MallDataControl.SPECIAL_NULL)
         {
            return -2;
         }
         if(this.m_linkToSpecial == 0)
         {
            this.checkLinkToSpecial();
         }
         return this.m_linkToSpecial;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function get prop() : PropBaseData
      {
         return this.m_prop;
      }
      
      public function get price() : Number
      {
         return this.m_price;
      }
      
      public function get sellState() : int
      {
         return this.m_sellState;
      }
      
      public function get curHeapNum() : int
      {
         return this.m_curHeapNum;
      }
      
      public function get useTime() : int
      {
         return this.m_useTime;
      }
      
      public function get frameState() : int
      {
         return this.m_frameState;
      }
      
      public function get mallID() : int
      {
         return this.m_mallID;
      }
      
      public function get specialRule() : int
      {
         return this.m_specialRule;
      }
      
      public function get timeLimitArr() : Array
      {
         return [this.m_specialParam[1],this.m_specialParam[2]];
      }
      
      public function get villageGroup() : int
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_CHARGE)
         {
            return this.m_specialParam[4];
         }
         return 0;
      }
      
      public function checkCanBuy() : Boolean
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_CHARGE && (this.m_specialParam[3] < 0 || this.m_specialParam[3] > this.m_villageBuyCount))
         {
            return true;
         }
         if(this.m_specialRule == MallDataControl.SPECIAL_GP && GameData.me.vipDays >= this.m_specialParam[1])
         {
            return true;
         }
         return false;
      }
      
      public function get GPDaysLimit() : int
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_GP && Boolean(this.m_specialParam))
         {
            return this.m_specialParam[1];
         }
         return 0;
      }
      
      public function set villageBuyCount(param1:int) : void
      {
         this.m_villageBuyCount = param1;
      }
      
      public function get villageBuyCount() : int
      {
         return this.m_villageBuyCount;
      }
      
      public function get origionPrice() : int
      {
         if(!this.m_hasCheckOrigionPrice)
         {
            this.checkOrigionPrice();
         }
         return this.m_origionPrice;
      }
      
      public function checkOrigionPrice() : void
      {
         this.m_hasCheckOrigionPrice = true;
         var _loc1_:MallData = MallDataControl.getInstance().getMallDataById(this.m_prop.itemId);
         if(Boolean(_loc1_))
         {
            this.m_origionPrice = _loc1_.price;
         }
         else
         {
            this.m_origionPrice = this.price;
         }
      }
      
      public function get iGive() : int
      {
         return this.m_iGive;
      }
      
      public function get startTime() : int
      {
         return this.m_startTime;
      }
      
      public function get endTime() : int
      {
         return this.m_endTime;
      }
      
      public function get presentList() : Array
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_PREASENT)
         {
            return [this.m_specialParam[1],this.m_specialParam[2],this.m_specialParam[3],this.m_specialParam[4]];
         }
         return null;
      }
      
      public function get consumeList() : Array
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_CONSUME)
         {
            return [this.m_specialParam[1],this.m_specialParam[2],this.m_specialParam[3],this.m_specialParam[4]];
         }
         return null;
      }
      
      public function get mallQuan() : Array
      {
         if(this.m_specialRule == MallDataControl.SPECIAL_QUAN)
         {
            return [this.m_specialParam[1],this.m_specialParam[2],this.m_specialParam[3]];
         }
         return null;
      }
   }
}

