package ui.newGuide
{
   import control.data.DataSoulAvatarControl;
   import data.SoulAvatarData;
   
   public class OneGuideData
   {
      
      public static const NPC_KINGDOM_ID:int = 2000073;
      
      public static const NPC_CATCH_SOUL_ID:int = 2000074;
      
      public static const NPC_HUNTER_SOUL_ID:int = 2000075;
      
      public static const NPC_ACTIVITY_ID:int = 2000076;
      
      public static const NPC_PK_ID:int = 2000077;
      
      public static const NPC_TOWER_ID:int = 2000078;
      
      public static const NPC_ADVENTURE_ID:int = 2000079;
      
      public static const NPC_BEAST_ID:int = 2000080;
      
      public static const DIALOG_PANEL:int = 1;
      
      public static const CAT_TIP:int = 2;
      
      public static const SOUL_BATTLE_ANIMATION:int = 3;
      
      public static const SOUL_SELECT_PANEL:int = 4;
      
      public static const GUIDE_MC:int = 5;
      
      private var m_index:int;
      
      private var m_mark:int;
      
      private var m_type:int;
      
      private var m_headPic:String;
      
      private var m_headx:int;
      
      private var m_heady:int;
      
      private var m_speakerName:String;
      
      private var m_text:String;
      
      private var m_hint:String;
      
      private var m_answer:String;
      
      private var m_function:Array;
      
      private var m_jumpStep:int;
      
      private var m_showType:int;
      
      private var m_sectionFirstName:String;
      
      private var m_sectionSecondName:String;
      
      private var m_tipType:int;
      
      private var m_special:String;
      
      private var m_nextStep:int;
      
      private var m_catStep:String;
      
      private var m_hasMask:Boolean;
      
      private var m_maskX:int;
      
      private var m_maskY:int;
      
      private var m_headDir:int;
      
      private var m_picDir:int;
      
      private var m_maskWidth:int;
      
      private var m_maskHeight:int;
      
      private var m_maskAlpha:int;
      
      private var m_mcId:int;
      
      private var m_rewardShow:Vector.<GuideRewardGroup>;
      
      public function OneGuideData(param1:XML)
      {
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:Array = null;
         var _loc10_:Array = null;
         var _loc12_:Array = null;
         var _loc5_:Array = null;
         super();
         m_index = int(param1.attribute("Index"));
         m_mark = int(param1.attribute("Mark"));
         m_type = int(param1.attribute("Type"));
         m_headPic = String(param1.attribute("HeadPic"));
         m_mcId = int(param1.attribute("McId"));
         var _loc2_:int = int(m_headPic);
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_);
         if(_loc3_)
         {
            m_headPic = _loc3_.bodyName;
            m_headx = _loc3_.bodyX;
            m_heady = _loc3_.bodyY;
         }
         var _loc13_:String = String(param1.attribute("PicPosition"));
         if(_loc13_ != "")
         {
            _loc7_ = _loc13_.split(",");
            m_headx = int(_loc7_[0]);
            m_heady = int(_loc7_[1]);
            if(_loc7_[2])
            {
               m_headDir = int(_loc7_[2]);
            }
            else
            {
               m_headDir = 1;
            }
            if(_loc7_[3])
            {
               m_picDir = int(_loc7_[3]);
            }
            else
            {
               m_picDir = 1;
            }
         }
         m_catStep = String(param1.attribute("Step"));
         m_speakerName = String(param1.attribute("SpeakerName"));
         m_text = String(param1.attribute("Text"));
         m_hint = String(param1.attribute("Hint"));
         m_answer = String(param1.attribute("Answer"));
         var _loc4_:String = String(param1.attribute("Function"));
         if(_loc4_ != "")
         {
            _loc8_ = _loc4_.split(",");
            m_function = [];
            _loc6_ = 0;
            while(_loc6_ < _loc8_.length)
            {
               m_function[_loc6_] = int(_loc8_[_loc6_]);
               _loc6_++;
            }
         }
         m_jumpStep = int(param1.attribute("JumpStep"));
         m_showType = int(param1.attribute("ShowType"));
         m_sectionFirstName = String(param1.attribute("SectionFirstName"));
         m_sectionSecondName = String(param1.attribute("SectionSecondName"));
         var _loc9_:String = String(param1.attribute("RewardShow"));
         if(_loc9_ == "")
         {
            this.m_rewardShow = null;
         }
         else
         {
            this.m_rewardShow = new Vector.<GuideRewardGroup>();
            _loc10_ = _loc9_.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc10_.length)
            {
               _loc12_ = (_loc10_[_loc6_] as String).split(",");
               m_rewardShow.push(new GuideRewardGroup(int(_loc12_[0]),int(_loc12_[1])));
               _loc6_++;
            }
         }
         m_tipType = int(param1.attribute("TipType"));
         m_special = String(param1.attribute("Special"));
         m_nextStep = int(param1.attribute("NextStep"));
         var _loc11_:String = String(param1.attribute("MaskInfo"));
         if(_loc11_ != "")
         {
            this.m_hasMask = true;
            _loc5_ = _loc11_.split(",");
            this.m_maskX = int(_loc5_[0]);
            this.m_maskY = int(_loc5_[1]);
            this.m_maskWidth = int(_loc5_[2]);
            this.m_maskHeight = int(_loc5_[3]);
            if(_loc5_[4])
            {
               this.m_maskAlpha = _loc5_[4];
            }
            else
            {
               this.m_maskAlpha = -1;
            }
         }
         else
         {
            this.m_hasMask = false;
         }
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function get mark() : int
      {
         return this.m_mark;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function changePicPosition(param1:Array) : void
      {
         m_headx = param1[3];
         m_heady = param1[4];
         if(param1[5])
         {
            m_headDir = param1[5];
         }
      }
      
      public function set headX(param1:int) : void
      {
         this.m_headx = param1;
      }
      
      public function set headY(param1:int) : void
      {
         this.m_heady = param1;
      }
      
      public function get headX() : int
      {
         return this.m_headx;
      }
      
      public function get headY() : int
      {
         return this.m_heady;
      }
      
      public function get headDir() : int
      {
         return this.m_headDir;
      }
      
      public function set headDir(param1:int) : void
      {
         this.m_headDir = param1;
      }
      
      public function get newFunction() : Array
      {
         return this.m_function;
      }
      
      public function get headPic() : String
      {
         return this.m_headPic;
      }
      
      public function get speakerName() : String
      {
         return this.m_speakerName;
      }
      
      public function get text() : String
      {
         return this.m_text;
      }
      
      public function get hint() : String
      {
         return this.m_hint;
      }
      
      public function set hint(param1:String) : void
      {
         this.m_hint = param1;
      }
      
      public function get answer() : String
      {
         return this.m_answer;
      }
      
      public function get jumpStep() : int
      {
         return this.m_jumpStep;
      }
      
      public function get showType() : int
      {
         return this.m_showType;
      }
      
      public function get rewardShow() : Vector.<GuideRewardGroup>
      {
         return this.m_rewardShow;
      }
      
      public function get sectionFirstName() : String
      {
         return this.m_sectionFirstName;
      }
      
      public function get sectionSecondName() : String
      {
         return this.m_sectionSecondName;
      }
      
      public function get tipType() : int
      {
         return this.m_tipType;
      }
      
      public function get special() : String
      {
         return this.m_special;
      }
      
      public function get catStep() : String
      {
         return this.m_catStep;
      }
      
      public function get nextStep() : int
      {
         return this.m_nextStep;
      }
      
      public function get hasMask() : Boolean
      {
         return this.m_hasMask;
      }
      
      public function changeMask(param1:Array) : void
      {
         m_maskX = param1[3];
         m_maskY = param1[4];
         m_maskWidth = param1[5];
         m_maskHeight = param1[6];
         if(param1[7])
         {
            m_maskAlpha = param1[7];
         }
      }
      
      public function get maskX() : int
      {
         return this.m_maskX;
      }
      
      public function get maskY() : int
      {
         return this.m_maskY;
      }
      
      public function get maskWidth() : int
      {
         return this.m_maskWidth;
      }
      
      public function get maskHeight() : int
      {
         return this.m_maskHeight;
      }
      
      public function get maskAlpha() : int
      {
         return this.m_maskAlpha;
      }
      
      public function get mcId() : int
      {
         return m_mcId;
      }
   }
}

