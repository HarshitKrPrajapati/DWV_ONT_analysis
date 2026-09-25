#include<iostream>
#include<fstream>
#include<string>
#include<vector>
#include<algorithm>
#include<cctype>
#include<sstream>

using namespace std;

void check()
{

	vector <string> ID, Ref, Cigar, Flag;

	ifstream if1;
	if1.open("IDs.txt");

	ifstream if2;
	if2.open("Flag.txt");

	ifstream if4;
	if4.open("Cigar.txt");

	ifstream if5;
	if5.open("prchp_Ref_P_map.fastq");

	int i=0;

	ofstream of1;

	of1.open("prchp_Ref_P_map_split.fastq");

	if(if1.is_open())
	{

		while(!if1.eof())
		{
			string line;

			getline(if1, line);

			ID.push_back(line);
		}
	}
	else
	{
		cout<<"Cannot read ID file"<<endl;
	}

	if(if2.is_open())
	{

		while(!if2.eof())
		{
			string line;

			getline(if2, line);

			Flag.push_back(line);
		}
	}
	else
	{
		cout<<"Cannot read flag file"<<endl;
	}

	if(if4.is_open())
	{

		while(!if4.eof())
		{
			string line;

			getline(if4, line);

			Cigar.push_back(line);
		}
	}
	else
	{
		cout<<"Cannot read cigar file"<<endl;
	}


	if(if5.is_open())
	{
		cout<<"fastq file open"<<endl;

		while(!if5.eof())
		{
			int read=0;
			string id, seq, symbl, phrd, clipseq1, clipseq2, clipphrd;
			string  w, x, y, z;

			getline(if5, id);
			w=id;

			getline(if5, seq);
			x=seq;

			getline(if5, symbl);
			y=symbl;

			getline(if5, phrd);
			z=phrd;

			
			int j=0;

			for(j=0; j<(ID.size()); j++)
			{
				if(w==ID[j])
				{
					int pos5=0, pos3=0, len=0, k=0, count=0, mark=0;
					string cig, num, alpha;

					read=read+1;

					if(Flag[j]=="0" || Flag[j]=="2048")
					{
						len=Cigar[j].size();
						cig=Cigar[j];

						for(k=0; k<len; k++)
						{
							if(isdigit(cig[k]))
							{
								num=num+cig[k];
							}
							else if(isalpha(cig[k]))
							{
								alpha=cig[k];

								if((alpha=="S")||(alpha=="H"))
								{
									count=count+1;
								}
								else
								{
									count=0;
									mark=1;
									num="";
								}
							}

							if((count==1) && (mark==0))
							{
								pos5=std::stoi(num);
								count=0;
								num="";
								//cout<<"5pos:"<<pos5<<" ";
							}

							if((count==1) && (mark==1))
							{
								pos3=std::stoi(num);
								count=0;
								num="";
								//cout<<"3pos:"<<pos3<<endl;
							}

							if(count>1)
							{
								cout<<"MORE THAN 2 Soft Clipping"<<endl;
							}
						}

						if(read==1)
						{
							clipseq1=x.substr(pos5,(x.size()-pos3-pos5));
							clipphrd=z.substr(pos5,(z.size()-pos3-pos5));

								of1<<w<<"_"<<read<<endl;
								of1<<clipseq1<<endl;
								of1<<y<<endl;
								of1<<clipphrd<<endl;

						}
						else if(read==2)
						{
							clipseq2=x.substr(pos5,(x.size()-pos3-pos5));
							clipphrd=z.substr(pos5,(z.size()-pos3-pos5));

							if(x.size()>=(clipseq1.size()+clipseq2.size()))
							{
								of1<<w<<"_"<<read<<endl;
								of1<<clipseq2<<endl;
								of1<<y<<endl;
								of1<<clipphrd<<endl;
							}
							else
							{
								cout<<"Same read aligned twice:"<<w<<endl;
								int prnt1 = x.size();
								int prnt2 = clipseq1.size();
								int prnt3 = clipseq2.size();
								cout<<prnt1<<endl<<prnt2<<endl<<prnt3<<endl;
							}
						}
					}

					if(Flag[j]=="16" || Flag[j]=="2064")
					{

						len=Cigar[j].size();
						cig=Cigar[j];

						for(k=0; k<len; k++)
						{
							if(isdigit(cig[k]))
							{
								num=num+cig[k];
							}
							else if(isalpha(cig[k]))
							{
								alpha=cig[k];

								if((alpha=="S")||(alpha=="H"))
								{
									count=count+1;
								}
								else
								{
									count=0;
									mark=1;
									num="";
								}
							}

							if((count==1) && (mark==0))
							{
								pos5=std::stoi(num);
								count=0;
								num="";
								//cout<<"5pos:"<<pos5<<" ";
							}

							if((count==1) && (mark==1))
							{
								pos3=std::stoi(num);
								count=0;
								num="";
								//cout<<"3pos:"<<pos3<<endl;
							}

							if(count>1)
							{
								cout<<"MORE THAN 2 Soft Clipping"<<endl;
							}
						}

						if(read==1)
						{
							clipseq1=x.substr(pos3,(x.size()-pos3-pos5));
							clipphrd=z.substr(pos3,(z.size()-pos3-pos5));

								of1<<w<<"_"<<read<<endl;
								of1<<clipseq1<<endl;
								of1<<y<<endl;
								of1<<clipphrd<<endl;

						}
						else if(read==2)
						{
							clipseq2=x.substr(pos3,(x.size()-pos3-pos5));
							clipphrd=z.substr(pos3,(z.size()-pos3-pos5));

							if(x.size()>=(clipseq1.size()+clipseq2.size()))
							{
								of1<<w<<"_"<<read<<endl;
								of1<<clipseq2<<endl;
								of1<<y<<endl;
								of1<<clipphrd<<endl;
							}
							else
							{
								cout<<"Same read aligned twice:"<<w<<endl;
								int prnt1 = x.size();
								int prnt2 = clipseq1.size();
								int prnt3 = clipseq2.size();
								cout<<prnt1<<endl<<prnt2<<endl<<prnt3<<endl;

							}

						}

					}
				}
			}
		}

		if1.close();
		if2.close();
		if4.close();
		if5.close();
		of1.close();

	}
	else
	{
		cout<<"Unable to open the fastq file."<<endl;
	}

}

int main()
{
	check();
	cout<<endl<<"Job is Done..!!"<<endl;

	return 0;
}

