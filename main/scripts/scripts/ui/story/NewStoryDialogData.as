package ui.story
{
   import control.data.DataSoulAvatarControl;
   import data.GameData;
   import data.SoulAvatarData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.taskData.TaskDataUtil;
   
   public class NewStoryDialogData
   {
      
      public static const STORY_PANEL:int = 1;
      
      public static const STORY_TIP:int = 2;
      
      public static const SWF_ANIMATION:int = 3;
      
      public static const STORY_STEP_PANEL:int = 4;
      
      private var m_storyId:int;
      
      private var m_stepId:int;
      
      private var m_type:int;
      
      private var m_headPic:String;
      
      private var m_headx:int;
      
      private var m_heady:int;
      
      private var m_showTop:Boolean;
      
      private var m_speakerName:String;
      
      private var m_text:String;
      
      private var m_hint:String;
      
      private var m_answer:String;
      
      private var m_showType:int;
      
      private var m_jumpStep:int;
      
      private var m_sectionFirstName:String;
      
      private var m_sectionSecondName:String;
      
      private var m_tipType:int;
      
      private var m_special:String;
      
      private var m_animationArr:String;
      
      private var m_skillAnimation:String;
      
      private var m_headDir:int;
      
      private var m_soulId:int;
      
      private var m_picDir:int;
      
      public function NewStoryDialogData(param1:XML)
      {
         var _loc4_:Array = null;
         super();
         m_storyId = int(param1.attribute("StoryId"));
         m_stepId = int(param1.attribute("StepId"));
         m_type = int(param1.attribute("Type"));
         m_headPic = String(param1.attribute("HeadPic"));
         m_soulId = int(param1.attribute("SoulID"));
         var _loc2_:int = int(m_headPic);
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_);
         if(_loc3_)
         {
            m_headPic = _loc3_.bodyName;
            m_headx = _loc3_.bodyX;
            m_heady = _loc3_.bodyY;
         }
         var _loc5_:String = String(param1.attribute("PicPosition"));
         if(_loc5_ != "")
         {
            _loc4_ = _loc5_.split(",");
            m_headx = int(_loc4_[0]);
            m_heady = int(_loc4_[1]);
            if(_loc4_[2])
            {
               m_headDir = int(_loc4_[2]);
            }
            else
            {
               m_headDir = 1;
            }
            if(_loc4_[3])
            {
               m_picDir = int(_loc4_[3]);
            }
            else
            {
               m_picDir = 1;
            }
         }
         m_speakerName = String(param1.attribute("SpeakerName"));
         m_text = String(param1.attribute("Text"));
         m_hint = String(param1.attribute("Hint"));
         m_answer = String(param1.attribute("Answer"));
         m_showType = int(param1.attribute("ShowType"));
         m_jumpStep = int(param1.attribute("JumpStep"));
         m_sectionFirstName = String(param1.attribute("SectionFirstName"));
         m_sectionSecondName = String(param1.attribute("SectionSecondName"));
         m_tipType = int(param1.attribute("TipType"));
         m_special = String(param1.attribute("Special"));
         m_animationArr = String(param1.attribute("Animation"));
         m_skillAnimation = String(param1.attribute("SkillAnimation"));
      }
      
      public function get showTop() : Boolean
      {
         return m_showType != 3;
      }
      
      public function get storyId() : int
      {
         return this.m_storyId;
      }
      
      public function get stepId() : int
      {
         return this.m_stepId;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get headX() : int
      {
         var _loc1_:SoulAvatarData = null;
         if(this.m_headPic == "PLAYER")
         {
            if(GameData.me.sex != 1)
            {
               return this.m_headx - 100;
            }
         }
         else if(this.m_headPic == "PLAYERSOUL")
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getSoulAvata(GameData.me.soulID);
            if(_loc1_)
            {
               return _loc1_.bodyX;
            }
            if(GameData.me.sex != 1)
            {
               return this.m_headx - 100;
            }
         }
         return this.m_headx;
      }
      
      public function get headY() : int
      {
         var _loc1_:SoulAvatarData = null;
         if(this.m_headPic == "PLAYERSOUL")
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getSoulAvata(GameData.me.soulID);
            if(_loc1_)
            {
               return _loc1_.bodyY;
            }
         }
         return this.m_heady;
      }
      
      public function get headDir() : int
      {
         return this.m_headDir;
      }
      
      public function get headPic() : String
      {
         var _loc1_:SoulAvatarData = null;
         if(this.m_headPic == "PLAYER")
         {
            if(GameData.me.sex == 1)
            {
               return "scene_touxiang_bsx_nan";
            }
            return "scene_touxiang_bsx_nv";
         }
         if(this.m_headPic == "PLAYERSOUL")
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getSoulAvata(GameData.me.soulID);
            if(_loc1_)
            {
               return _loc1_.bodyName;
            }
            if(GameData.me.sex == 1)
            {
               return "scene_touxiang_bsx_nan";
            }
            return "scene_touxiang_bsx_nv";
         }
         return this.m_headPic;
      }
      
      public function get speakerName() : String
      {
         if(this.m_speakerName == "PLAYERNAME")
         {
            return GameData.me.name;
         }
         return this.m_speakerName;
      }
      
      public function get text() : String
      {
         return changeText(this.m_text);
      }
      
      public function get hint() : String
      {
         return this.m_hint;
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
      
      public function get soulId() : int
      {
         return this.m_soulId;
      }
      
      public function get special() : String
      {
         return this.m_special;
      }
      
      private function changeText(param1:String) : String
      {
         var _loc2_:SoulSlotData = null;
         var _loc3_:String = null;
         var _loc4_:String = TaskDataUtil.convertTextColor(param1);
         var _loc6_:String = "$PLAYERNAME$";
         if(_loc4_.indexOf(_loc6_) != -1)
         {
            while(_loc4_.indexOf(_loc6_) != -1)
            {
               _loc4_ = _loc4_.replace(_loc6_,GameData.me.name);
            }
         }
         var _loc5_:String = "$SOULNAME$";
         if(_loc4_.indexOf(_loc5_) != -1)
         {
            _loc2_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            _loc3_ = "？";
            if(!_loc2_)
            {
               _loc2_ = SoulModel.getInstance().getSoul(1);
            }
            if(_loc2_ && _loc2_.ball)
            {
               _loc3_ = _loc2_.ball.name;
            }
            while(_loc4_.indexOf(_loc5_) != -1)
            {
               _loc4_ = _loc4_.replace(_loc5_,_loc3_);
            }
         }
         return _loc4_;
      }
      
      public function get animationArr() : String
      {
         return this.m_animationArr;
      }
      
      public function get skillAnimation() : String
      {
         return this.m_skillAnimation;
      }
      
      public function get picDir() : int
      {
         return m_picDir;
      }
      
      public function set animationArr(param1:String) : void
      {
         m_animationArr = param1;
      }
   }
}

